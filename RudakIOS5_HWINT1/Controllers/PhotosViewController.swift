import UIKit
import iOSIntPackage

class PhotosViewController: UIViewController {
    
    private let imagePublisher = ImagePublisherFacade()
    private var images: [UIImage] = []
    private var isLoadingStarted = false
    private lazy var collectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 4
        layout.minimumInteritemSpacing = 4

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        collectionView.backgroundColor = .systemBackground
        collectionView.translatesAutoresizingMaskIntoConstraints = false

        collectionView.dataSource = self
        collectionView.delegate = self

        collectionView.register(
            UICollectionViewCell.self,
            forCellWithReuseIdentifier: "PhotoCell"
        )

        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        title = "Фотографии"

        setupCollectionView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        imagePublisher.subscribe(self)

        print("Подписка добавлена")
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        guard !isLoadingStarted else { return }

        isLoadingStarted = true

        imagePublisher.addImagesWithTimer(
            time: 1.0,
            repeat: 20
        )
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)

        imagePublisher.removeSubscription(for: self)

        print("Подписка отменена")
    }

    private func setupCollectionView() {

        view.addSubview(collectionView)

        NSLayoutConstraint.activate([

            collectionView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),

            collectionView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),

            collectionView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),

            collectionView.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            )
        ])
    }


}

extension PhotosViewController: ImageLibrarySubscriber {

    func receive(images: [UIImage]) {

        DispatchQueue.main.async { [weak self] in

            self?.images = images

            self?.collectionView.reloadData()

            print("Получено фотографий: \(images.count)")
        }
    }
}


extension PhotosViewController: UICollectionViewDataSource {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {

        return images.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "PhotoCell",
            for: indexPath
        )

        let imageView = UIImageView(
            image: images[indexPath.item]
        )

        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true

        cell.backgroundView = imageView

        return cell
    }
}

extension PhotosViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        let width = floor(
            (collectionView.bounds.width - 8) / 3
        )

        return CGSize(
            width: width,
            height: width
        )
    }
}
