//
//  ViewModels.swift
//  Maser_AbsherHackathon
//
//  Created by Aliah Alhameed on 09/06/1447 AH.
//
import SwiftUI

// ViewModel لشاشة الترحيب
class WelcomeViewModel: ObservableObject {
    // يمكن إضافة منطق التحقق من الأذونات هنا
}

// ViewModel لشاشة الخطوات
class StepsViewModel: ObservableObject {
    @Published var steps: [ReportStep] = [
        ReportStep(id: 1, title: "تصوير مشهد الحادث", description: "التقط صورة تُظهر السيارتين وموقع الحادث بوضوح لتسهيل تحليل المشهد.", iconName: "camera.fill"),
        ReportStep(id: 2, title: "تصوير سيارة A ( الطرف الأول )", description: "التقط صورة لسيارتك تشمل رقم اللوحة ومكان الضرر.", iconName: "car.fill"),
        ReportStep(id: 3, title: "تصوير سيارة B ( الطرف الثاني )", description: "التقط صورة للطرف الآخر تشمل رقم اللوحة ومكان الاصطدام.", iconName: "car.side.fill"),
        ReportStep(id: 4, title: "مراجعة بيانات الحادث", description: "راجع البيانات قبل إرسالها لإصدار التقرير الرسمي.", iconName: "doc.text.fill"),
        ReportStep(id: 5, title: "إرسال ومعالجة البلاغ", description: "إنشاء التقرير وإرساله للمرور وشركات التأمين.", iconName: "paperplane.fill")
    ]
}

// ViewModel لشاشة مشهد الحادث
class AccidentSceneViewModel: ObservableObject {
    @Published var requiredPhotos: [AccidentPhoto] = [
        AccidentPhoto(title: "نقطة الاصطدام", imageName: "car.2.fill", isTaken: true), // مثال صورة ملتقطة
        AccidentPhoto(title: "علامات الحادث", imageName: "road.lanes", isTaken: false),
        AccidentPhoto(title: "موقع الحادث", imageName: "mappin.and.ellipse", isTaken: false)
    ]
    
    let locationText = "طريق الملك فهد - الرياض 24.774265 / 46.738586"
    let timeText = "PM 02:40"
}
