import PlaygroundSupport
import UIKit

var greeting = "Hello, playground"

let bubbleView = UIView() // UIView(frame: CGRect(origin: .zero, size: CGSize(width: 70, height: 40)))

func addChatBubble(width: CGFloat, height: CGFloat) {
    // 對話框路徑
    let chatBubblePath = UIBezierPath()
    chatBubblePath.move(to: CGPoint(x: 15, y: 0))
    chatBubblePath.addLine(to: CGPoint(x: width, y: 0))
    chatBubblePath.addLine(to: CGPoint(x: width, y: height))
    chatBubblePath.addLine(to: CGPoint(x: 15, y: height))
    chatBubblePath.addLine(to: CGPoint(x: 15, y: 20))
    chatBubblePath.addLine(to: CGPoint(x: 0, y: 0))
    chatBubblePath.close()
    let chatBubbleLayer = CAShapeLayer()
    chatBubbleLayer.path = chatBubblePath.cgPath
    bubbleView.layer.mask = chatBubbleLayer
}

func addChatOutBubble(width: CGFloat, height: CGFloat) {
    // 對話框路徑
    let chatBubblePath = UIBezierPath()
    chatBubblePath.move(to: CGPoint(x: bubbleView.bounds.width, y: 0))
    chatBubblePath.addLine(to: CGPoint(x: bubbleView.bounds.width - width, y: 0))
    chatBubblePath.addLine(to: CGPoint(x: bubbleView.bounds.width - width, y: height))
    chatBubblePath.addLine(to: CGPoint(x: bubbleView.bounds.width - 15, y: height))
    chatBubblePath.addLine(to: CGPoint(x: bubbleView.bounds.width - 15, y: 20))
    chatBubblePath.addLine(to: CGPoint(x: bubbleView.bounds.width, y: 0))
    chatBubblePath.close()
    let chatBubbleLayer = CAShapeLayer()
    chatBubbleLayer.path = chatBubblePath.cgPath
    bubbleView.layer.mask = chatBubbleLayer
}

let ooo = addChatBubble(width: bubbleView.bounds.width, height: bubbleView.bounds.height)
let ppp = addChatOutBubble(width: bubbleView.bounds.width, height: bubbleView.bounds.height)

print(ooo)
print(ppp)
