import QtQuick 2.0
import "../components/platform"

PagePL {
    id: page
    title: "Expanding sections"

    ExpandingSectionGroupPL {
        ExpandingSectionPL {
            title: "First section"
            content.sourceComponent: LabelPL {
                text: "Content of the first section"
            }
        }

        ExpandingSectionPL {
            title: "Second section"
            content.sourceComponent: LabelPL {
                text: "Content of the second section"
            }
        }
    }
}
