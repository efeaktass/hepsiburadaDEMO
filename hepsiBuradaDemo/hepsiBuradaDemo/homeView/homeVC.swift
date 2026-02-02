//
//  homeVC.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//


import UIKit

enum segmentControlItems:String{
    case movies,music,ebook,podcast
}

class homeVC: UIViewController {

    @IBOutlet weak var customSearch: customSearchBar!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var segmentControl: UISegmentedControl!
    var searchedText = ""
    var sText : String = ""
    var entityPoint : String = ""
    var paginationLimit = 20
    var tableViewData = [MediaModel]()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setDelegates()
        registerCells()
        customSearch.customDelegate = self
        

    }
    
 
    @IBAction func segmentControl_Pressed(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            entityPoint = ""
        case 1:
            entityPoint = segmentControlItems.music.rawValue
        case 2:
            entityPoint = segmentControlItems.ebook.rawValue
        case 3:
            entityPoint = segmentControlItems.podcast.rawValue
        default:
            entityPoint = ""
        }
        callService()
        
        
    }
    
    func callService(){
        self.view.endEditing(true)
        let endStringUrl : String = {
            return "term=\(searchedText)&limit=\(paginationLimit)&entity=\(entityPoint)"
        }()
      
        APIService.shared.apiToGetMedias(endpoint: endStringUrl,
                                         completion: { (resultModel) in
                                            
            DispatchQueue.main.async {
                self.tableViewData = resultModel.results ?? [MediaModel]()
                self.tableView.reloadData()
            }
                                  
        })
       
    }
    
    func setDelegates(){
        tableView.dataSource = self
        tableView.delegate = self
    }
    
    func registerCells() {
        let nib = UINib(nibName : "homePageCellTableViewCell", bundle : nil)
        tableView.register(nib, forCellReuseIdentifier: "homePageCellTableViewCell")
    }
    
    
}
extension homeVC : UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tableViewData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
            guard let cell : homePageCellTableViewCell = tableView.dequeueReusableCell(withIdentifier: "homePageCellTableViewCell", for:indexPath) as? homePageCellTableViewCell else{return UITableViewCell()}
        let model = tableViewData[indexPath.row]
        cell.setupCell(model: model)
    
            return cell
        }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let data = tableViewData[indexPath.row]
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "detailVC") as? detailVC
        vc?.selectedMedia = data
        self.navigationController?.pushViewController(vc!, animated: true)
        
        
        
        

    }
}


extension homeVC : CustomSearchBarDelegate{
    func textSender(str: String) {
        self.searchedText = str
        if !searchedText.isEmpty {
            self.callService()
        }
    }
}
