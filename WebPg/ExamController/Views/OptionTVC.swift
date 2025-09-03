//
//  OptionTVC.swift
//  AppAvyaas
//
//  Created by Amresh Subedi on 8/13/20.
//  Copyright © 2020 Amresh Subedi. All rights reserved.
//

import UIKit

class OptionTVC: UITableViewCell {
    static let cellID:String = "OptionTVC"
    @IBOutlet weak var ansLabel: UILabel!
    @IBOutlet weak var ansButton: CustomButton!
    @IBOutlet weak var tickImage: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
struct QuestionModel{
    var question: String?
    var answer: [Answer]
    
    static func getQuestion() -> [QuestionModel]{
        let question = [QuestionModel(question: "What is your name?", answer: [Answer(response: "K.P"),Answer(response: "Oli"),Answer(response: "Shera"),Answer(response: "120 anos")]),QuestionModel(question: "What is your father name?", answer: [Answer(response: "boli"),Answer(response: "toli"),Answer(response: "Roli "),Answer(response: "Moli anos")]),QuestionModel(question: "What is your?", answer: [Answer(response: "K.P"),Answer(response: "Oli"),Answer(response: "Shera"),Answer(response: "120 anos")]),QuestionModel(question: "What?", answer: [Answer(response: "K.P"),Answer(response: "Oli"),Answer(response: "Shera"),Answer(response: "120 anos")])]
        return question
    }
    
}
struct Answer {
    var response: String?
}
