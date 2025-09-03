//
//  StartPracticeViewController.swift
//  AppAvyaas
//
//  Created by Amresh Subedi on 8/13/20.
//  Copyright © 2020 Amresh Subedi. All rights reserved.
//

import UIKit

class StartPracticeViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet var questionView: UIView!
    @IBOutlet weak var questionNumLabel: UILabel!
    @IBOutlet weak var questionLabel: UILabel!
    
    var selectedIndex: Int?{
        didSet{
            tableView.reloadData()
        }
    }
    var truIndex: Int?
    var falseIndex: Int?
    var selectedAnswer: [String]?
    var ansTitle: [String] = ["A","B","C","D"]
    var startIndex: Int = 0{
        didSet{
            self.tableView.reloadData()
        }
    }
    var question: [QuestionModel] = QuestionModel.getQuestion()
    override func viewDidLoad() {
        super.viewDidLoad()
        loadTableView()
        tableView.tableHeaderView = questionView
        questionNumLabel.text = question[startIndex].question ?? ""
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.isNavigationBarHidden = false
        self.navigationItem.hidesBackButton = true
        self.navigationItem.title = "Practice"
    }
    func loadTableView(){
        self.tableView.register(UINib(nibName: OptionTVC.cellID, bundle: nil), forCellReuseIdentifier: OptionTVC.cellID)
    }
    @IBAction func nextAction(_ sender: Any) {
        self.startIndex = startIndex + 1
        if startIndex < question.count {
            questionNumLabel.text = question[startIndex].question ?? ""
            //self.tableView.allowsSelection = false
            self.selectedIndex = nil
            self.tableView.reloadData()
        }else{
            print("Finished")
        }
    }
    
    @IBAction func submitAction(_ sender: Any) {
        self.view.window?.rootViewController?.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func quizeCardAction(_ sender: Any) {
        
    }
}
extension StartPracticeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.section == 0{
            self.selectedIndex = indexPath.row
            self.selectedAnswer?.append(question[startIndex].answer[indexPath.row].response ?? "N/A")
            self.tableView.reloadData()
        }
    }
}
extension StartPracticeViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return question[section].answer.count
        }
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: OptionTVC.cellID, for: indexPath) as! OptionTVC
            cell.selectionStyle = .none
            if truIndex == indexPath.row {
                cell.tickImage.isHidden = false
                cell.tickImage.image = UIImage(named: "iconCorrect")
            }else if falseIndex == indexPath.row {
                cell.tickImage.isHidden = false
                cell.tickImage.image = UIImage(named: "iconWrong")
            }else{
                cell.tickImage.isHidden = true
            }
            cell.ansLabel.text = question[startIndex].answer[indexPath.row].response
            cell.ansButton.setTitle(ansTitle[indexPath.row], for: .normal)
            if selectedIndex == indexPath.row {
                cell.ansButton.backgroundColor = UIColor.green
                cell.ansButton.setTitleColor(UIColor.white, for: .normal)
            }else{
                cell.ansButton.backgroundColor = UIColor.lightGray
                cell.ansButton.setTitleColor(UIColor.black, for: .normal)
            }
            return cell
        }
        return UITableViewCell()
    }
}
