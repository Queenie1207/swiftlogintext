////
////  LTPhoneCountryViewModel.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by Emp-210204 on 2023/6/2.
////  Copyright © 2023 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import PhoneNumberKit
//
//class LTPhoneCountryViewModel: BaseViewModel {
//    private(set) var phoneCodes: [LTPhoneCountryCodeViewModel] = []
//    private(set) var selectPhoneCodeViewModel: LTPhoneCountryDetailViewModel = LTPhoneCountryDetailViewModel()
//
//    // MARK: 取得國碼
//
//    func setPhoneCountryViewModel(selectViewModel: LTPhoneCountryDetailViewModel) {
//        selectPhoneCodeViewModel = selectViewModel
//        getPhoneContryCodes()
//    }
//
//    private func getPhoneContryCodes() {
//        let phoneNumberKit: PhoneNumberKit = PhoneNumberKit()
//        var countrys: [LTPhoneCountryDetailViewModel] = []
//        for _country in phoneNumberKit.allCountries().removeDuplicateElement() {
//            if let countryCode: UInt64 = phoneNumberKit.countryCode(for: _country) {
//                let _countries = phoneNumberKit.countries(withCode: countryCode)
//                for _countrie in _countries ?? [] {
//                    var country: LTPhoneCountryDetailViewModel = LTPhoneCountryDetailViewModel()
//                    country.countryNum = "+\(countryCode)"
//                    let eName: String? = NSLocale(localeIdentifier: "en").displayName(forKey: .countryCode, value: _countrie)
//                    let cName: String? = NSLocale(localeIdentifier: "ZH_TW").displayName(forKey: .countryCode, value: _countrie) // Locale(identifier: "zh_TW").localizedString(forRegionCode: _countrie)
//                    country.eName = eName ?? ""
//                    country.cName = cName ?? ""
//                    countrys.append(country)
//                }
//            }
//        }
//        countrys = countrys.removeDuplicateElement()
//        setCountryCodeNames(countrys.sorted(by: { $0.eName < $1.eName }))
//    }
//
//    private func setCountryCodeNames(_ countrys: [LTPhoneCountryDetailViewModel]) {
//        var sectionList: [LTPhoneCountryCodeViewModel] = []
//        let eNames: [String] = countrys.map({ String($0.eName.prefix(1)) }).sorted().removeDuplicateElement()
//        for _eName in eNames {
//            var section: LTPhoneCountryCodeViewModel = LTPhoneCountryCodeViewModel()
//            section.title = _eName.description
//            section.sectionIndexTitle = _eName.description
//            section.countryCodes = countrys.filter({ $0.eName.prefix(1) == _eName.description })
//            sectionList.append(section)
//        }
//        let hotNations: [String] = ["台灣", "中國大陸"]
//        var hotNationSectionViewModel: LTPhoneCountryCodeViewModel = LTPhoneCountryCodeViewModel()
//        hotNationSectionViewModel.title = "熱門"
//        hotNationSectionViewModel.sectionIndexTitle = "#"
//
//        for _nation in hotNations {
//            if let _hotNation: LTPhoneCountryDetailViewModel = countrys.first(where: { $0.cName == _nation }) {
//                hotNationSectionViewModel.countryCodes.append(_hotNation)
//            }
//        }
//        sectionList.insert(hotNationSectionViewModel, at: 0)
//        phoneCodes = sectionList
//        removeSpecialPhoneCodes()
//    }
//
//    private func removeSpecialPhoneCodes() {
//        if let sepcialTitleIndex: Int = phoneCodes.firstIndex(where: { $0.sectionIndexTitle == "Å" }) {
//            let countryCodes: [LTPhoneCountryDetailViewModel] = phoneCodes[sepcialTitleIndex].countryCodes
//            phoneCodes.remove(at: sepcialTitleIndex)
//            phoneCodes[1].countryCodes.append(contentsOf: countryCodes)
//        }
//
//        if let lowercaseTitleIndex: Int = phoneCodes.firstIndex(where: { $0.sectionIndexTitle == "w" }) {
//            phoneCodes.remove(at: lowercaseTitleIndex)
//        }
//    }
//}
