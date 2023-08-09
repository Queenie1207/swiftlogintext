//
//  String+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit
import Alamofire
import CoreData

extension String {
    
    var htmlToAttributedString: NSAttributedString? {
        guard let data = data(using: .utf8, allowLossyConversion: true) else { return NSAttributedString() }
        do {
            return try NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding: String.Encoding.utf8.rawValue], documentAttributes: nil)
        } catch {
            return NSAttributedString()
        }
    }
    
    var htmlToString: String {
        return htmlToAttributedString?.string ?? ""
    }
    
    var htmlTo16AttributedString: NSAttributedString {
        let newContent = NSMutableAttributedString(attributedString: htmlToAttributedString ?? NSAttributedString(string: ""))
        newContent.addAttribute(NSAttributedString.Key.font, value: UIFont.systemFont(ofSize: 16.0), range: NSRange.init(location: 0, length: newContent.string.count))
        return newContent
    }
    
    /// 將 $12334 字串->Int
    var priceStrToInt: Int {
        var priceStr: String = self.replace(target: "$", withString: "").replace(target: "＄", withString: "")
        priceStr = priceStr.replace(target: ",", withString: "")
        priceStr = priceStr.replace(target: " ", withString: "")
        return Int(priceStr) ?? 0
    }
    
    var htmlToPrettyString: NSAttributedString {
        var strContent = self
        strContent = strContent.replace(target: "[BB]", withString: "<font color=\"blue\">")
        strContent = strContent.replace(target: "[RR]", withString: "<font color=\"red\">")
        strContent = strContent.replace(target: "[GG]", withString: "<font color=\"green\">")
        strContent = strContent.replace(target: "[//]", withString: "</font>")
        strContent = strContent.replace(target: "<br>", withString: "<br />")
        return strContent.htmlToAttributedString ?? NSAttributedString(string: "")
    }
    
    var htmlTo16PrettyString: NSAttributedString {
        let newContent = NSMutableAttributedString(attributedString: htmlToPrettyString)
        newContent.addAttribute(NSAttributedString.Key.font, value: UIFont.systemFont(ofSize: 16.0), range: NSRange.init(location: 0, length: newContent.string.count))
        return newContent
    }
    
    func createHtmlToIconString(font: UIFont = UIFont.systemFont(ofSize: 16.0), color: UIColor = .black87) -> NSAttributedString {
        let imageDic: [String: String] = ["[AIR]": "icon_tourDay_flights", "[BUS]": "icon_tourDay_bus", "[BOATS]": "icon_tourDay_boat", "[TRAIN]": "icon_tourDay_train", "[WALK]": "icon_tourDay_walk", "[BICYCLE]": "icon_tourday_bike", "[PINETREE]": "icon_tourDay_forest", "[BAMBOO]": "icon_tourDay_farm", "[SCHOOL]": "icon_tourDay_culture", "[INDIGENOUS]": "icon_tourDay_aboriginal"]
        let attr = NSMutableAttributedString(string: self, attributes: [NSAttributedString.Key.font: font, NSAttributedString.Key.foregroundColor: color])

        for item in imageDic {
            while attr.string.contains(item.key) {
                let attachment: NSTextAttachment = NSTextAttachment()
                attachment.image = UIImage(named: item.value)
                attachment.bounds = CGRect(x: 0, y: -6, width: 24, height: 24)
                if let _range = attr.string.range(of: item.key) {
                    attr.replaceCharacters(in: NSRange(_range, in: attr.string), with: NSAttributedString(attachment: attachment))
                }
            }
        }
        attr.replace("[ar]", withImage: UIImage(named: "icon_arrow_circle_red"))
        let paraph = NSMutableParagraphStyle()
        paraph.lineSpacing = 5
        attr.addAttribute(NSAttributedString.Key.paragraphStyle, value: paraph, range: NSRange.init(location: 0, length: attr.string.count))
        return attr
    }
    
    var htmlDecodedString: String {
        return self.htmlToAttributedString?.string ?? ""
    }
    
    var htmlTo16String: NSAttributedString? {
        let paraph = NSMutableParagraphStyle()
        paraph.lineSpacing = 10
        let newContent = NSMutableAttributedString(attributedString: htmlToAttributedString ?? NSAttributedString(string: ""))
        newContent.addAttribute(NSAttributedString.Key.font, value: UIFont.systemFont(ofSize: 16), range: NSRange.init(location: 0, length: newContent.string.count))
        newContent.addAttribute(NSAttributedString.Key.paragraphStyle, value: paraph, range: NSRange.init(location: 0, length: newContent.string.count))
        return newContent
    }
    
    var linkTo16String: NSAttributedString? {
        let newContent = NSMutableAttributedString(attributedString: htmlToAttributedString ?? NSAttributedString(string: ""))
        newContent.addAttribute(NSAttributedString.Key.link, value: self, range: NSRange.init(location: 0, length: newContent.string.count))
        newContent.addAttribute(NSAttributedString.Key.font, value: UIFont.systemFont(ofSize: 16), range: NSRange.init(location: 0, length: newContent.string.count))
        return newContent
    }
    
    var isHtmlValue:Bool {
        return (self.range(of: "<(\"[^\"]*\"|'[^']*'|[^'\">])*>", options: .regularExpression) != nil)
    }
    // 字元ASCII排序
    func asciiToSortString()-> String {
        var dataStr = self
        if let data:Data = self.data(using: .ascii) {
            let sortList:[String] = data.map { String(format:"%02x", $0) }.sorted(by: { $0 < $1 })
            dataStr = sortList.joined()
            return dataStr
        }
        return dataStr
    }
    
    
    /// WKWebView,loadHTMLString 使用 spacingTotal:左右間距
    func htmlToFixedSizeString(size aSize: Int = 16, spacingTotal: CGFloat = 0.0,fullWidth: Bool = false) -> String {
        var newStr = self
        if self.contains("&lt;") {
            newStr = htmlToString
        }
        
        newStr = newStr.replace(target: " />", withString: "/>")
        // kuo 不使用html格式的話，不放大size 的話，文字會太小 *2.5只是大概
        if fullWidth {
            return "<span style=font-size:\(CGFloat(aSize) * 2.5)px>\(newStr)</span>"
        }
        /// 210826 kuo 註解 目前我找不到如何讓圖片字是大小，所以先不用html 語法
        ///         <meta name = "viewport" content = "user-scalable=no, width=device-width,height=device-height">
        let header: String = """
        <head>
        <header><meta name='viewport' content='width=device-width, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0, user-scalable=no'>
            <style>
                body {
                    font-family: "Avenir";
                    font-size: \(aSize)px;
                    padding: \(spacingTotal * 2.0)px,\(spacingTotal)px;
                }
            </style>
        </head>
        <body>
        """
        /// 210826 kuo
        //        var newStr = self
        if self.contains("&lt;") {
            newStr = htmlToString
        }
        newStr = newStr.replace(target: " />", withString: "/>")
        return header + newStr + "</body>"
    }
    
    
    
    func match(_ pattern: String) -> Bool {
        let _regex: NSRegularExpression? = try? NSRegularExpression(pattern: pattern, options: NSRegularExpression.Options.caseInsensitive)
        if let _matches: [NSTextCheckingResult] = _regex?.matches(in: self, options: [], range: NSRange(location: 0, length: self.count)) {
            return _matches.count > 0
        } else {
            return false
        }
    }
    
    func createAttributed(font: UIFont = UIFont.boldSystemFont(ofSize: 14.0), textColor: UIColor = UIColor.black.withAlphaComponent(0.6)) -> NSMutableAttributedString {
        let _attr: NSMutableAttributedString =
        NSMutableAttributedString(string: self,
                                  attributes: [NSAttributedString.Key.font: font,
                                               NSAttributedString.Key.foregroundColor: textColor])
        return _attr
    }
    
    func createBlackAttributed(font: UIFont = UIFont.boldSystemFont(ofSize: 14.0)) -> NSMutableAttributedString {
        let _attr: NSMutableAttributedString =
        NSMutableAttributedString(string: self,
                                  attributes: [NSAttributedString.Key.font: font,
                                               NSAttributedString.Key.foregroundColor: UIColor.black.withAlphaComponent(0.8)])
        return _attr
    }

    func createBlackForLinkAttributed(linkKey: String, font: UIFont = UIFont.systemFont(ofSize: 14.0), color: UIColor = UIColor.black87) -> NSMutableAttributedString {
        let _attr: NSMutableAttributedString =
        NSMutableAttributedString(string: self, attributes: [NSAttributedString.Key.font: font, NSAttributedString.Key.foregroundColor: color, NSAttributedString.Key.underlineColor: color, NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue, NSAttributedString.Key.link: linkKey])
        return _attr
    }
    
    func hasEmoji() -> Bool {
        let pattern = "[\\ud83c\\udc00-\\ud83c\\udfff]|[\\ud83d\\udc00-\\ud83d\\udfff]|[\\u2600-\\u27ff]"
        return self.match(pattern)
    }
    // 數字變中文 1-> 一 ，3 -> 三
    func getNumberToChineseNumber(_ number: Int) -> String {
        let formatter:NumberFormatter = NumberFormatter()
        formatter.locale = Locale(identifier: "zh_TW")
        formatter.numberStyle = .spellOut
        let chinesesNumber: String = formatter.string(from: NSNumber(value: number)) ?? ""
        return chinesesNumber
    }

    func getStringForDate(_ type: String = "yyyy/MM/dd HH:mm:ss") -> Date? {
        let _format: DateFormatter = DateFormatter()
        _format.dateFormat = type
        _format.locale = Locale(identifier: "zh_Hant_TW")
        _format.timeZone = TimeZone(identifier: "Asia/Taipei")
        let _date: Date? = _format.date(from: self)
        return _date
    }
    
    func getStringForDateInLocale(_ type: String = "yyyy/MM/dd HH:mm:ss") -> Date? {
        let _format: DateFormatter = DateFormatter()
        _format.dateFormat = type
        let _date: Date? = _format.date(from: self)
        return _date
    }
    
    func getStringDateForWeekdayString(_ type: String = "yyyy/MM/dd HH:mm:ss") -> String {
        let _format: DateFormatter = DateFormatter()
        _format.dateFormat = type
        var _week: String = ""
        if let _date: Date = _format.date(from: self) {
            _week = _date.getDateForWeekdayString()
        }
        return _week
    }
    /// endIndex => offsetBy
    func subString(_ startIndex: Int, endIndex: Int) -> String {
        guard startIndex < self.count, startIndex + endIndex < self.count else { return "" }
        let _start = self.index(self.startIndex, offsetBy: startIndex)
        let _end = self.index(_start, offsetBy: endIndex)
        return subString(_start, endIndex: _end)
    }
    
    func subString(_ startStr: String, endStr: String) -> String {
        let _start = self.firstIndex(of: Character(startStr)) ?? self.startIndex
        let _end = self.firstIndex(of: Character(endStr)) ?? self.startIndex
        return subString(_start, endIndex: _end)
    }
    
    
    
    private func subString(_ startIndex: String.Index, endIndex: String.Index) -> String {
        let _subString = self[startIndex..<endIndex]
        return _subString.description
    }
    
    
    
    func addNumberStyle(_ int: Int, _ numberStyle: NumberFormatter.Style = .decimal) -> String {
        let _formatter: NumberFormatter = NumberFormatter()
        _formatter.numberStyle = numberStyle
        let _number: NSNumber = NSNumber(value: int)
        guard let _numberStr = _formatter.string(from: _number) else { return "" }
        let _str: String = "\(self)\(_numberStr)"
        return _str
    }
    
    /// 搜尋字串
    func searchString(aWhat: String) -> Int? {
        let _exp = try? NSRegularExpression(pattern: aWhat, options: [])
        let _match = (_exp != nil) ? _exp!.firstMatch(in: self, options: [], range: NSMakeRange(0, self.utf16.count)) : nil
        return (_match != nil) ? _match!.range.location : nil
    }
    
    func replace(target: String, withString: String) -> String {
        return self.replacingOccurrences(of: target, with: withString, options: NSString.CompareOptions.literal, range: nil)
    }
    
    func pregReplace(pattern: String, with: String,options: NSRegularExpression.Options = []) -> String {
        let regex = try! NSRegularExpression(pattern: pattern, options: options)
        return regex.stringByReplacingMatches(in: self, options: [],
                                              range: NSMakeRange(0, self.count),
                                              withTemplate: with)
    }
    
    func leftPadding(toLength: Int, withPad character: Character) -> String {
        let newLength = self.count
        if newLength < toLength {
            return String(repeatElement(character, count: toLength - newLength)) + self
        } else {
            return String(self[index(self.startIndex, offsetBy: newLength - toLength)...])
        }
    }
    
    func getCNWeekDayStr() -> String {
        var dayStrs: [String] = [String]()
        for day in self {
            switch day {
            case "1":
                dayStrs.append("週ㄧ")
            case "2":
                dayStrs.append("週二")
            case "3":
                dayStrs.append("週三")
            case "4":
                dayStrs.append("週四")
            case "5":
                dayStrs.append("週五")
            case "6":
                dayStrs.append("週六")
            case "7":
                dayStrs.append("週日")
            default:
                break
            }
        }
        return dayStrs.joined(separator: "、")
    }
    /// 是否有注音
    /*
     注音符號 Unicode 範圍
     * ㄅㄆㄇ ~ ㄧㄨㄩ：\u3105-\u3129
     * 一聲(ˉ)：\u02C9
     * 二聲(ˊ)：\u02CA
     * 三聲(ˇ)：\u02C7
     * 四聲(ˊ)：\u02CB
     * 輕聲(˙)：\u02D9
     */
    func isContainsPhoneticCharacters() -> Bool {
        return self.match("[\\u3105-\\u3129\\u02C9\\u02CA\\u02C7\\u02CB\\u02D9]")
    }
    
    func compress() -> String? {
        guard let tempUuid = NSUUID(uuidString: self) else { return nil }
        var tempUuidBytes: UInt8 = 0
        tempUuid.getBytes(&tempUuidBytes)
        let data = Data(bytes: &tempUuidBytes, count: 16)
        let base64 = data.base64EncodedString(options: NSData.Base64EncodingOptions())
        return base64.replacingOccurrences(of: "=", with: "")
    }
    
    func checkTWID() -> Bool {
        // 身分證字數少於2時會閃退
        guard self.count > 2 else { return false }
        let _idString: NSString = self as NSString
        // 身份證驗證公式：X = n1*1 + n2*9 + n3*8 + n4*7 + n5*6 + n6*5 + n7*4 + n8*3 + n9*2 + n10*1 + n11*1，最後 X 除以 10 如果能整除表示為合法的身份證
        // 將身份證的第一碼英文按照下面字典轉換成兩個數字（n1,n2）
        let _countryCode: [String: (Int, Int)] = ["A":(1,0), "B":(1,1), "C":(1,2), "D":(1,3), "E":(1,4), "F":(1,5), "G":(1,6), "H":(1,7), "I":(3,4), "J":(1,8), "K":(1,9), "L":(2,0), "M":(2,1), "N":(2,2), "O":(3,5), "P":(2,3), "Q":(2,4), "R":(2,5), "S":(2,6), "T":(2,7), "U":(2,8), "V":(2,9), "W":(3,2), "X":(3,0), "Y":(3,1), "Z":(3,3)]
        // 把公式中的每一個乘數寫進 _magnificationRates 陣列
        let _magnificationRates :[Int] = [1, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1]
        // _numbers 陣列用來儲存 _idString 轉換之後的每一個數字
        var _numbers :[Int] = [Int]()
        // _resultX 用來儲存公式計算的結果
        var _resultX :Int = 0
        var _result :Bool = false
        
        // 因為字典的對應值是 tuples(元組) 型態，所以要先產生一個 tuples 型態的物件去儲存它，在個別存入陣列中
        if let (_n1, _n2): (Int, Int) = _countryCode[_idString.substring(to: 1).uppercased()] {
            _numbers.append(_n1)
            _numbers.append(_n2)
        }
        
        // 使用 For 迴圈去巡覽身份證第二碼開始的數字，並存入陣列中
        for _index in 1..._idString.substring(from: 1).count {
            if let _number :Int = Int(_idString.substring(with: NSMakeRange(_index, 1))) {
                _numbers.append(_number)
            }
        }
        
        // 使用 For 迴圈將 _numbers 陣列的值依照驗證公式計算
        for _index in 0..<_numbers.count {
            let _num = _numbers[_index] * _magnificationRates[_index]
            _resultX += _num
        }
        
        if _resultX % 10 == 0 {
            _result = true
        }
        
        return _result
    }
    
    func checkMail() -> Bool {
        return self.match("^([a-z0-9_\\.-]+)@([\\da-z\\.-]+)\\.([a-z\\.]{2,6})$")
    }
    
    func nsRange(from range: Range<String.Index>) -> NSRange {
        return NSRange(range, in: self)
    }
    
    func ranges(of searchString: String, options mask: NSString.CompareOptions = [], locale: Locale? = nil) -> [Range<String.Index>] {
        var ranges: [Range<String.Index>] = []
        while let range = range(of: searchString, options: mask, range: (ranges.last?.upperBound ?? startIndex)..<endIndex, locale: locale) {
            ranges.append(range)
        }
        return ranges
    }
    
    func nsRanges(of searchString: String, options mask: NSString.CompareOptions = [], locale: Locale? = nil) -> [NSRange] {
        let ranges = self.ranges(of: searchString, options: mask, locale: locale)
        return ranges.map { nsRange(from: $0) }
    }
    
    func nsRange(of searchString: String) -> NSRange? {
        if let range = self.range(of: searchString) {
            return NSRange(range, in: self)
        }
        return nil
    }
    
    func getMtbAttStr(target: String, link: String) -> NSAttributedString {
        let labelAtributes: [NSAttributedString.Key: Any]  = [NSAttributedString.Key.link: link]
        
        let message: NSString = self as NSString
        let mtbAttStr = NSMutableAttributedString(string: message as String)
        mtbAttStr.addAttributes(labelAtributes, range: message.range(of: target))
        mtbAttStr.addAttribute(NSAttributedString.Key.font, value: UIFont.systemFont(ofSize: 14.0), range: message.range(of: self))
        return mtbAttStr
    }
    
    /// JSON 字串轉 Dictionary
    var convertToDictionary: [String: Any]? {
        if let data = self.data(using: .utf8) {
            do {
                return try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
            } catch {
                print(error.localizedDescription)
            }
        }
        return nil
    }
}

extension NSAttributedString {
    
    func attributedStringWithResizedImages(with maxWidth: CGFloat) -> NSAttributedString {
        let _maxWidth: CGFloat = maxWidth - 10.0 // ?!!!
        let text = NSMutableAttributedString(attributedString: self)
        text.enumerateAttribute(NSAttributedString.Key.attachment, in: NSMakeRange(0, text.length), options: .init(rawValue: 0), using: { (value, range, stop) in
            if let attachement = value as? NSTextAttachment {
                if let image = attachement.image(forBounds: attachement.bounds, textContainer: NSTextContainer(), characterIndex: range.location) {
                    if image.size.width > _maxWidth {
                        let newImage = image.resizeImage(scale: _maxWidth/image.size.width)
                        let newAttribut = NSTextAttachment()
                        newAttribut.image = newImage
                        text.addAttribute(NSAttributedString.Key.attachment, value: newAttribut, range: range)
                    }
                }
            }
        })
        return text
    }
}

extension NSMutableAttributedString {
    
    func replace(_ str: String, withImage image: UIImage?) {
        if let _range: Range = self.string.range(of: str) {
            let _nsRange: NSRange = NSRange(_range, in: self.string)
            let _imageAttachment: NSTextAttachment = NSTextAttachment()
            _imageAttachment.image = image
            let _imageString: NSAttributedString = NSAttributedString(attachment: _imageAttachment)
            self.replaceCharacters(in: _nsRange, with: _imageString)
            replace(str, withImage: image)
        }
    }
    
}

extension UIImage {
    
    func resizeImage(scale: CGFloat) -> UIImage {
        let newSize = CGSize(width: self.size.width*scale, height: self.size.height*scale)
        let rect = CGRect(origin: CGPoint.zero, size: newSize)
        UIGraphicsBeginImageContext(newSize)
        self.draw(in: rect)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return newImage ?? UIImage()
    }
    
    class func imageWithLabel(label: UILabel) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(label.bounds.size, false, 0.0)
        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        label.layer.render(in: context)
        let img = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return img
    }
}

extension UIImageView {
    
    //       case Up //0：默認方向
    //       case Down //1：180°旋轉
    //       case Left //2：逆時針旋轉90°
    //       case Right //3：順時針旋轉90°
    //       case UpMirrored //4：水平翻轉
    //       case DownMirrored //5：水平翻轉
    //       case LeftMirrored //6：垂直翻轉
    //       case RightMirrored //7：垂直翻轉
    
    /// 翻轉圖片 參考資料 https://www.hangge.com/blog/cache/detail_974.html
    func flipImage(orientation: UIImage.Orientation) {
        guard let _image = self.image else {
            return
        }
        // 翻转图片
        let flipImage = UIImage(cgImage: _image.cgImage!,
                                scale: _image.scale,
                                orientation: orientation
        )
        self.image = flipImage
    }
}

extension String: ParameterEncoding {
    
    public func encode(_ urlRequest: URLRequestConvertible, with parameters: Parameters?) throws -> URLRequest {
        var request = try urlRequest.asURLRequest()
        request.httpBody = data(using: .utf8, allowLossyConversion: false)
        return request
    }
    
}

extension Int {
    func toCNInt() -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = NumberFormatter.Style(rawValue: UInt(CFNumberFormatterRoundingMode.roundHalfDown.rawValue))!
        let string: String = formatter.string(from: NSNumber(integerLiteral: self)) ?? ""
        return string
    }
    
    /// 乘與四倍後，改為千位數單位 ex. 1000 => 4k
    var quadrupleToK: String {
        let count = self * 4
        if count < 1000 {
            return count.description
        } else {
            return (count / 1000).description + "k"
        }
    }
    
}
