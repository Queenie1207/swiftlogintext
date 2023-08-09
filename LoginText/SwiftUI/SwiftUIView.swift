//
//  SwiftUIView.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/7/18.
//

import SwiftUI

struct SwiftUIView: View {
    var learningList: [SwiftUITestingModel]
    var body: some View {
//        List(learningList){
//            listModel in showYellowList(yellowList: listModel)
//        }.navigationTitle(Text("Test"))
        showYellowList()
    }
}


struct showYellowList: View {
//    var yellowList: SwiftUITestingModel
    var body: some View {
        HStack(spacing: 1) {
            SelectStoreView()
            ImageStoreView()
            ImageStoreView()
        }.background(Color(UIColor.greyishBrown1))
            .frame(height: 60)
    }
}

struct SelectStoreView: View {
    var body: some View {
        HStack {
            Text("區域：總/分公司")
                .background(Color.yellow)
            Text("*")
                .frame(alignment: .center)
        }.frame(height: 30.0)
//            .background(Color.blue)
    }
}

struct ImageStoreView: View {
    var body: some View {
        VStack(alignment: .center) {
            Image("comment")
                .frame(width: 27.0, height: 27.0)
                .padding(EdgeInsets(top: 8, leading: 19, bottom: 5, trailing: 19))
            Text("附近門市")
                .font(.system(size: 12.0))
                .padding(.bottom, 8)
        }.background(Color.blue)
    }
}

private var learingListViewModel: [SwiftUITestingModel] = [
    SwiftUITestingModel(id: 1, name: "A"),
    SwiftUITestingModel(id: 2, name: "B"),
    SwiftUITestingModel(id: 3, name: "C"),
    SwiftUITestingModel(id: 4, name: "D"),
]

struct SwiftUIView_Previews: PreviewProvider {
    static var previews: some View {
        SwiftUIView(learningList: learingListViewModel)
    }
}
