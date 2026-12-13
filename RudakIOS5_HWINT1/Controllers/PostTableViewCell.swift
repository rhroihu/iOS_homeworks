import UIKit
import SnapKit
import StorageService
import iOSIntPackage

final class PostTableViewCell: UITableViewCell {

    static let reuseIdentifier = "PostTableViewCell"

    private let imageProcessor = ImageProcessor()

    private let filters: [ColorFilter] = [
        .noir,
        .chrome,
        .fade,
        .process,
        .tonal,
        .transfer,
        .sepia(intensity: 0.8),
        .posterize
    ]

    private let authorLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 20)
        label.textColor = .label
        label.numberOfLines = 1
        return label
    }()

    private let postImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.backgroundColor = .secondarySystemBackground
        return imageView
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        return label
    }()

    private let likesLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .label
        return label
    }()

    private let viewsLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .label
        label.textAlignment = .right
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        selectionStyle = .none
        setupViews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()

        authorLabel.text = nil
        descriptionLabel.text = nil
        likesLabel.text = nil
        viewsLabel.text = nil
        postImageView.image = nil
    }

    func configure(with post: Post, filterIndex: Int) {
        authorLabel.text = post.author
        descriptionLabel.text = post.description
        likesLabel.text = "Likes: \(post.likes)"
        viewsLabel.text = "Views: \(post.views)"

        guard let sourceImage = sourceImage(named: post.image) else {
            postImageView.image = nil
            return
        }

        let selectedFilter = filters[filterIndex % filters.count]

        imageProcessor.processImage(
            sourceImage: sourceImage,
            filter: selectedFilter
        ) { [weak self] filteredImage in
            self?.postImageView.image = filteredImage
        }
    }

    private func sourceImage(named name: String) -> UIImage? {
        switch name {
        case "mountain":
            return Images.mountain
        case "sunset":
            return Images.sunset
        default:
            return UIImage(named: name)
        }
    }

    private func setupViews() {
        contentView.addSubview(authorLabel)
        contentView.addSubview(postImageView)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(likesLabel)
        contentView.addSubview(viewsLabel)
    }

    private func setupConstraints() {
        authorLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(16)
            make.leading.trailing.equalToSuperview().inset(16)
        }

        postImageView.snp.makeConstraints { make in
            make.top.equalTo(authorLabel.snp.bottom).offset(12)
            make.leading.trailing.equalToSuperview().inset(16)
            make.height.equalTo(200)
        }

        descriptionLabel.snp.makeConstraints { make in
            make.top.equalTo(postImageView.snp.bottom).offset(12)
            make.leading.trailing.equalToSuperview().inset(16)
        }

        likesLabel.snp.makeConstraints { make in
            make.top.equalTo(descriptionLabel.snp.bottom).offset(12)
            make.leading.equalToSuperview().offset(16)
            make.bottom.equalToSuperview().inset(16)
        }

        viewsLabel.snp.makeConstraints { make in
            make.centerY.equalTo(likesLabel.snp.centerY)
            make.trailing.equalToSuperview().inset(16)
            make.leading.greaterThanOrEqualTo(likesLabel.snp.trailing).offset(8)
        }
    }
}
