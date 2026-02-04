import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12
import QtQuick.Shapes 1.12

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

  Rectangle{
      id:myrect
      width: 50
      height: 50
      color: "red"
  }

  SequentialAnimation{
      id:mysequence
      running: true
      loops: Animation.Infinite

      NumberAnimation{
          target: myrect
          property: "width"
          from:50
          to:100
          duration: 1000
          easing.type: Easing.InOutQuad
      }
      NumberAnimation{
          target: myrect
          property: "height"
          from:50
          to:100
          duration: 1000
          easing.type: Easing.InOutQuad
      }

      NumberAnimation{
          target: myrect
          property: "width"
          from:100
          to:50
          duration: 1000
          easing.type: Easing.InOutQuad
      }

      NumberAnimation{
          target: myrect
          property: "height"
          from:100
          to:50
          duration: 1000
          easing.type: Easing.InOutQuad
      }

  }


}
