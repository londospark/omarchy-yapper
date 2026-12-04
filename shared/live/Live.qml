pragma Singleton
import QtQuick 6.12

// The one Service.qml instance, reachable from the bar widget as well.
//
// The bar widget normally resolves its service through `bar.shell`, the
// capability-scoped surface the host gives the bar. A replacement bar (a clone
// of omarchy.bar, such as londo.bar) is deliberately given a service-less
// facade, so that lookup returns null there and the widget looks like the
// daemon is missing. The service is the same plugin, not another plugin's, so
// it registers itself here and the widget falls back to it when the bar
// cannot provide it.
QtObject {
  property var service: null
}
