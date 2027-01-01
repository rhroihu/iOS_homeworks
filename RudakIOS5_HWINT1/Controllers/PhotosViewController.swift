import UIKit
import iOSIntPackage

class PhotosViewController: UIViewController {
    
    private let imageProcessor = ImageProcessor()
    private var originalImages: [UIImage] = []
    private var images: [UIImage] = []
    private var testIndex = 0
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
        loadImages()
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
                title: "Тест 1",
                style: .plain,
                target: self,
                action: #selector(runNextTest)
            )
    }
    
    private func loadImages() {

        originalImages = Images.allCases
            .filter { $0 != .checkmark }
            .map { $0.image(name: $0) }

        images = originalImages

        collectionView.reloadData()
    }
    
    private func processImages(
        sourceImages: [UIImage],
        filter: ColorFilter,
        qos: QualityOfService,
        name: String
    ) {

        navigationItem.rightBarButtonItem?.isEnabled = false

        print("Начата обработка: \(name)")

        let startTime = ProcessInfo.processInfo.systemUptime

        imageProcessor.processImagesOnThread(
            sourceImages: sourceImages,
            filter: filter,
            qos: qos
        ) { @Sendable [weak self] processedImages in

            let elapsedTime =
                ProcessInfo.processInfo.systemUptime - startTime

            let formattedTime = String(
                format: "%.3f",
                elapsedTime
            )

            print("\(name): \(formattedTime) сек.")
            print("Главный поток: \(Thread.isMainThread)")

            DispatchQueue.main.async {

                guard let self = self else { return }

                self.images = processedImages.compactMap { image in

                    guard let image = image else { return nil }

                    return UIImage(cgImage: image)
                }

                self.collectionView.reloadData()

                self.navigationItem.rightBarButtonItem?.isEnabled = true

                self.navigationItem.rightBarButtonItem?.title =
                    "Тест \(self.testIndex + 1)"
            }
        }
    }
    
    @objc private func runNextTest() {

        let tests: [(
            name: String,
            images: [UIImage],
            filter: ColorFilter,
            qos: QualityOfService
        )] = [

            (
                "userInitiated / noir",
                originalImages,
                .noir,
                .userInitiated
            ),

            (
                "utility / noir",
                originalImages,
                .noir,
                .utility
            ),

            (
                "background / noir",
                originalImages,
                .noir,
                .background
            ),

            (
                "utility / sepia / 4 фото",
                Array(originalImages.prefix(4)),
                .sepia(intensity: 1.0),
                .utility
            ),

            (
                "background / colorInvert / 3 фото",
                Array(originalImages.prefix(3)),
                .colorInvert,
                .background
            )
        ]

        let test = tests[testIndex]

        testIndex = (testIndex + 1) % tests.count

        images = originalImages
        collectionView.reloadData()

        processImages(
            sourceImages: test.images,
            filter: test.filter,
            qos: test.qos,
            name: test.name
        )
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
