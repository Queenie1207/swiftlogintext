//
//  Date+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import Foundation

extension Date {
    /// Date轉String
    func getDateForString(_ aType: String = "yyyy/MM/dd HH:mm:ss") -> String {
        let _format: DateFormatter = DateFormatter()
        _format.dateFormat = aType
        _format.locale = Locale(identifier: "zh_Hant_TW")
        _format.timeZone = TimeZone(identifier: "Asia/Taipei")
        let _dateStr: String = "\(_format.string(from: self))"
        return _dateStr
    }
    // 出發日
    func getDateForStringInTW(_ aType: String = "yyyy/MM/dd HH:mm:ss") -> String {
        let _format: DateFormatter = DateFormatter()
        _format.dateFormat = aType
        _format.locale = Locale(identifier: "zh_Hant_TW")
        _format.timeZone = TimeZone(identifier: "Asia/Taipei")
        let _dateStr: String = "\(_format.string(from: self))"
        return _dateStr
    }

    func getDateForStringInLocale(_ aType: String = "yyyy/MM/dd HH:mm:ss", locale: Locale? = nil, timeZone: TimeZone? = nil) -> String {
        let _format: DateFormatter = DateFormatter()
        _format.dateFormat = aType
        _format.locale = locale
        _format.timeZone = timeZone
        let _dateStr: String = "\(_format.string(from: self))"
        return _dateStr
    }

    /// 取得可使用日期(年月周日時分秒)
    func getDateForComponents() -> DateComponents {
        let _units: NSCalendar.Unit = [NSCalendar.Unit.year, NSCalendar.Unit.month, NSCalendar.Unit.weekOfMonth, NSCalendar.Unit.day, NSCalendar.Unit.hour, NSCalendar.Unit.minute, NSCalendar.Unit.second]
        let _calendar: Calendar = Calendar.current
        let _components: DateComponents = (_calendar as NSCalendar).components(_units, from: self)
        return _components
    }

    /// 取得可使用日期(星期)
    func getDateForWeekday() -> Int {
        let _units: NSCalendar.Unit = NSCalendar.Unit.weekday
        let _calendar: Calendar = Calendar.current
        let _components: DateComponents = (_calendar as NSCalendar).components(_units, from: self)
        return _components.weekday!
    }

    /// 星期Int轉String
    func getDateForWeekdayString() -> String {
        let _weekdayArray: [String] = ["日", "一", "二", "三", "四", "五", "六"]
        let _weekdayInt: Int = getDateForWeekday()
        let _weekdayStr: String = "\(_weekdayArray[_weekdayInt - 1])"
        return _weekdayStr
    }

    /// 加天數
    func plusDay(_ aPlusYear: Int?, _ aPlusMonth: Int?, _ aPlusDay: Int?, _ aPlusMinute: Int?) -> Date {
        var _components: DateComponents = getDateForComponents()
        _components.year = _components.year! + ((aPlusYear == nil) ? 0 : aPlusYear!)
        _components.month = _components.month! + ((aPlusMonth == nil) ? 0 : aPlusMonth!)
        _components.day = _components.day! + ((aPlusDay == nil) ? 0 : aPlusDay!)
        _components.minute = _components.minute! + ((aPlusMinute == nil) ? 0 : aPlusMinute!)
        let _date: Date = Calendar.current.date(from: _components)!
        return _date
    }
    /// 計算天數
    func countingDays(_ aToData: Date) -> Int {
        let _calendar: Calendar = Calendar.current
        let _components = (_calendar as NSCalendar).components(.day, from: self, to: aToData, options: [])

        return _components.day!
    }
    /// 計算時間 rethrow 分鐘
    func countingTimes(_ aToData: Date) -> Int {
        let _calendar: Calendar = Calendar.current
        let _components = (_calendar as NSCalendar).components(.minute, from: self, to: aToData, options: [])
        return _components.minute!
    }

    /// 計算時間 rethrow 小時
    func countingHourTimes(_ aToData: Date) -> Int {
        let _calendar: Calendar = Calendar.current
        let _components = (_calendar as NSCalendar).components(.hour, from: self, to: aToData, options: [])
        return _components.hour!
    }

    /// 回傳時分秒 HH:MM:SS
    func countingHourMinuteSecond(_ aToDate: Date) -> String {
        let _calendar: Calendar = Calendar.current
        let _components: DateComponents = (_calendar as NSCalendar).components([.hour, .minute, .second], from: self, to: aToDate, options: [])
        let hour: String = _components.hour ?? 0 < 10 ? "0\(_components.hour ?? 0)" : "\(_components.hour ?? 0)"
        let minute: String = _components.minute ?? 0 < 10 ? "0\(_components.minute ?? 0)" : "\(_components.minute ?? 0)"
        let second: String = _components.second ?? 0 < 10 ? "0\(_components.second ?? 0)" : "\(_components.second ?? 0)"
        return "\(hour):\(minute):\(second)"
    }

    /// 計算幾個月
    func countingMonths(_ aFromDate: Date, _ aToDate: Date? = nil) -> Int {
        let toDate: Date = aToDate == nil ? self : aToDate!
        let _calendar: Calendar = Calendar.current
        let _components = (_calendar as NSCalendar).components(.month, from: aFromDate, to: toDate, options: [])

        return _components.month!
    }

    /// 算年紀
    func getAge(_ birthday: String, type: String = "yyyy/MM/dd") -> Int {
        
        let birthdayDate: Date = birthday.getStringForDate(type) ?? birthday.getStringForDate("yyyy-MM-dd") ?? Date()
        let birthdayDateCompon = birthdayDate.getDateForComponents()
        let authDateCompon: DateComponents = self.getDateForComponents()
        let month: String = birthdayDateCompon.month! < 10 ? "0\(birthdayDateCompon.month!)" : "\(birthdayDateCompon.month!)"
        let day: String = birthdayDateCompon.day! < 10 ? "0\(birthdayDateCompon.day!)" : "\(birthdayDateCompon.day!)"
        let newbirthdayDate: Date = "\(authDateCompon.year!)/\(month)/\(day)".getStringForDate("yyyy/MM/dd") ?? Date()
        /// MARK: KUO 20211209 小郭是北七@@
        var age = authDateCompon.year! - birthdayDateCompon.year!
        if self < newbirthdayDate {
            age = age - 1
        }
        return age
    }

    // 計算日期相差Ｎ天 calenderComponent: Calendar.Component 預設天數
    // return 根據傳入的 calenderComponent 回傳相對應的數字 ex 傳day return 相差的天數
    // 目前只根據年月日時分秒，做相對應的return 其餘一律回傳day
    func daysBetweenDate(_ calenderComponent: Calendar.Component = .day, toDate: Date) -> Int {
        let components = Calendar.current.dateComponents([calenderComponent], from: self, to: toDate)
        switch calenderComponent {
        case .year:
            return components.year ?? 0
        case .month:
            return components.month ?? 0
        case .day:
            return components.day ?? 0
        case .hour:
            return components.hour ?? 0
        case .minute:
            return components.minute ?? 0
        case .second:
            return components.second ?? 0
        default:
            return components.day ?? 0
        }
    }

    // 計算日期相差Ｎ天
    func daysBetweenDate(toDate: Date) -> Int {
        let components = Calendar.current.dateComponents([.day], from: self, to: toDate)
        return components.day ?? 0
    }
    /// 時區轉換
    func convertToTimeZone(initTimeZone: TimeZone, timeZone: TimeZone) -> Date {
         let delta = TimeInterval(timeZone.secondsFromGMT(for: self) - initTimeZone.secondsFromGMT(for: self))
         return addingTimeInterval(delta)
    }
    // 日期是否小於今天
    func isLessThanToday() -> Bool {
        return self.getDateForString("yyyyMMdd") < Date().getDateForString("yyyyMMdd")
    }
}
