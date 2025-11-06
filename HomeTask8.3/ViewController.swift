//
//  ViewController.swift
//  HomeTask8.3
//
//  Created by Victoria Griboedova on 1.11.25.
//

import UIKit

class ViewController: UIViewController {
    
    let circleSize: CGFloat = 60
    let moveStep: CGFloat = 50
    
    var circleView: UIView!
    
    @IBOutlet weak var upButton: UIButton!
    
    enum Direction {
        case up, down, left, right
        
        func offset(step: CGFloat) -> CGPoint {
            switch self {
            case .up: return CGPoint(x: 0, y: -step)
            case .down: return CGPoint(x: 0, y: step)
            case .left: return CGPoint(x: -step, y: 0)
            case .right: return CGPoint(x: step, y: 0)
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        createCircle()
    }
    
    func createCircle() {
        let safeFrame = view.safeAreaLayoutGuide.layoutFrame
        
        let maxX = safeFrame.maxX - circleSize
        let maxY = upButton.frame.origin.y - circleSize
        
        let randomX = CGFloat.random(in: safeFrame.minX...maxX)
        let randomY = CGFloat.random(in: safeFrame.minY...maxY)
        
        circleView = UIView(frame: CGRect(x: randomX, y: randomY, width: circleSize, height: circleSize))
        circleView.backgroundColor = .green
        circleView.layer.cornerRadius = circleSize / 2
        view.addSubview(circleView)
    }
    
    func moveCircle(to direction: Direction) {
        let offset = direction.offset(step: moveStep)
        let newX = circleView.frame.origin.x + offset.x
        let newY = circleView.frame.origin.y + offset.y
        
        let safeFrame = view.safeAreaLayoutGuide.layoutFrame
        let maxX = safeFrame.maxX - circleSize
        let maxY = upButton.frame.origin.y - circleSize
        
        if newX < safeFrame.minX || newX > maxX || newY < safeFrame.minY || newY > maxY {
            print("Не могу туда двигаться!")
            return
        }
        circleView.frame.origin.x = newX
        circleView.frame.origin.y = newY
    }
    
    @IBAction func upButtonPressed(_ sender: UIButton) {
        moveCircle(to: .up)
    }
    
    @IBAction func downButtonPressed(_ sender: UIButton) {
        moveCircle(to: .down)
    }
    
    @IBAction func leftButtonPressed(_ sender: UIButton) {
        moveCircle(to: .left)
    }
    
    @IBAction func rightButtonPressed(_ sender: UIButton) {
        moveCircle(to: .right)
    }

}

