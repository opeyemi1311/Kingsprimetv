//
//  AvPlayer.swift
//  Kingsprimetv
//
//  Created by Chijioke Nwachukwu on 2022-12-23.
//

import UIKit
import AVKit
import AVFoundation

class AvPlayer: UIViewController {
    
    var urlValue: URL?
 // var urlValue = newURL?

    override func viewDidLoad() { super.viewDidLoad()
    // Do any additional setup after loading the view.
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated); playVideo() }
    
    private func playVideo(){
        
    guard let path=Bundle.main.path(forResource: "test", ofType:"m3u8") else {
        
        debugPrint("test.mp4 not found");
        
        return }
        
        let player = AVPlayer(url: URL(fileURLWithPath: path))
        let playerController = AVPlayerViewController()
        playerController.player=player;
        present(playerController, animated: true) {
        player.play()
            
            
        } } }
