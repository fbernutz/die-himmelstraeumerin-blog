---
date: 2026-09-10 16:00
description: A sketchnote titled "Master Swift UI Data Flow and avoiding view update pitfalls" by Natalia Panferova. It outlines principles for optimizing Swift UI performance, emphasizing techniques like minimizing body changes, using @State and @Observable, creating small views
tags: iOS, iosdevuk, iosdevuk-26, conference, swiftui, data-flow
image: images/sketchnotes/iosdevuk26-master-swiftui-data-flow-small.jpg
sketchnoteMetadata.contentCreator: Natalia Panferova
sketchnoteMetadata.linkToContentCreator: https://bsky.app/profile/natpanferova.bsky.social
title: iOSDevUK 2026: Master Swift UI Data Flow and avoiding view update pitfalls
---

## Detailed image description of the sketchnote

- `Self._printChanges()` to get info about why a view changes
- parent reevaluated then child gets initialized
- minimize body changes for improved performance
- only pass in the values a view needs (e.g. specific props)
- view initialization != body evaluation, the framework controls body evaluation
- data that needs to change (during view's lifecycle) -> @State (Xcode 27 lazy init macro)
- @observable class > struct, if view needs only parts of it
- avoid changing/creating state in a view's initializer
- even though environment is not used, it will re-evaluate the body
- avoid environment values for frequent updates
- create small views
- `@Observable` > `ObservableObject`
- init's should be small + cheap
- `task(id:)` when state needs async work
- `.onChange(of:initial:)` for short sync updates
- if child should edit parent-owned data, pass `Binding`
- use Environment when dependency belongs to the surrounding context rather than one specific relationship
- `@Entry` as default expression
- calculation should be in view model rather than body
- do not remove / add views unnecessarily (update the content instead)
