import Foundation
import Publish
import SplashPublishPlugin

extension PublishingStep where Site == HimmelstraeumerinBlog {
    static func addSketchnoteImagesToRSSContent() -> Self {
        .step(named: "Add sketchnote images to RSS content") { context in 
            let siteURL = context.site.url

            context.sections[.sketchnotes].mutateItems { item in 
                guard let imagePath = item.imagePath else { return }

                let fullImagePath = imagePath.string.originalImagePath
                let imageURL = siteURL.appendingPathComponent(fullImagePath)
                let imageHTML = """
                <p>
                    <img src="\(imageURL.absoluteString)" alt="\(item.description)" />
                </p>
                """

                item.body.html = imageHTML + item.body.html
            }
        }
    }
}
