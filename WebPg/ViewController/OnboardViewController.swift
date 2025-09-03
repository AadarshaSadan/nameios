import UIKit
import SwiftyOnboard

class OnboardViewController: UIViewController {

    var swiftyOnboard: SwiftyOnboard!
    let colors: [UIColor] = [.white, .white, .white]
    let titleArray = [
        "Welcome to NAME Online!",
        "Multiple Choice Based Application",
        "Train Smart, Learn Fast"
    ]
    let subTitleArray = [
        "A smart way to prepare for Entrance Exam.",
        "Large volume of questions that are continuously updated.",
        "Review your performance and practice accordingly."
    ]

    private let gradientLayer: CAGradientLayer = {
        let blue = UIColor(red: 69/255, green: 127/255, blue: 202/255, alpha: 1.0).cgColor
        let purple = UIColor(red: 166/255, green: 172/255, blue: 236/255, alpha: 1.0).cgColor
        let layer = CAGradientLayer()
        layer.colors = [purple, blue]
        layer.startPoint = CGPoint(x: 0.5, y: 0.18)
        return layer
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        addBackgroundGradient()
        setupSwiftyOnboard()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = view.bounds
        swiftyOnboard.frame = view.bounds
    }

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }

    private func addBackgroundGradient() {
        view.layer.insertSublayer(gradientLayer, at: 0)
    }

    private func setupSwiftyOnboard() {
        swiftyOnboard = SwiftyOnboard(frame: view.bounds, style: .light)
        swiftyOnboard.dataSource = self
        swiftyOnboard.delegate = self
        view.addSubview(swiftyOnboard)
    }

    @objc func handleSkip() {
        AppPreferences.appRunsForFirstTime = false
        (UIApplication.shared.delegate as? AppDelegate)?.showmainView()
    }

    @objc func handleContinue(sender: UIButton) {
        AppPreferences.appRunsForFirstTime = false
        (UIApplication.shared.delegate as? AppDelegate)?.showmainView()
    }
}

extension OnboardViewController: SwiftyOnboardDataSource, SwiftyOnboardDelegate {
    func swiftyOnboardNumberOfPages(_ swiftyOnboard: SwiftyOnboard) -> Int {
        return titleArray.count
    }

    func swiftyOnboardBackgroundColorFor(_ swiftyOnboard: SwiftyOnboard,
                                          atIndex index: Int) -> UIColor? {
        return colors[index]
    }

    func swiftyOnboardPageForIndex(_ swiftyOnboard: SwiftyOnboard,
                                   index: Int) -> SwiftyOnboardPage? {
        let page = SwiftyOnboardPage()
        page.imageView.image = UIImage(named: "space\(index)")

        page.title.font = UIFont.boldSystemFont(ofSize: 22)
        page.subTitle.font = UIFont.systemFont(ofSize: 16)

        page.title.text = titleArray[index]
        page.subTitle.text = subTitleArray[index]
        return page
    }

    func swiftyOnboardViewForOverlay(_ swiftyOnboard: SwiftyOnboard)
        -> SwiftyOnboardOverlay? {
        let overlay = SwiftyOnboardOverlay()
        overlay.skipButton.addTarget(self, action: #selector(handleSkip), for: .touchUpInside)
        overlay.continueButton.addTarget(self, action: #selector(handleContinue), for: .touchUpInside)

        overlay.continueButton.setTitleColor(.white, for: .normal)
        overlay.continueButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        overlay.skipButton.setTitleColor(.black, for: .normal)
        overlay.skipButton.titleLabel?.font = UIFont.systemFont(ofSize: 16)

        return overlay
    }

    func swiftyOnboardOverlayForPosition(_ swiftyOnboard: SwiftyOnboard,
                                         overlay: SwiftyOnboardOverlay,
                                         for position: Double) {
        let currentPage = Int(round(position))
        overlay.pageControl.currentPage = currentPage
        overlay.continueButton.tag = currentPage

        if currentPage < titleArray.count - 1 {
            overlay.continueButton.setTitle("Continue", for: .normal)
            overlay.skipButton.setTitle("Skip", for: .normal)
            overlay.skipButton.isHidden = false
        } else {
            overlay.continueButton.setTitle("Get Started", for: .normal)
            overlay.skipButton.isHidden = true
        }
    }
}

