# Goals
- Todo app for the non-commital
- Build a native app using strictly services provided by Apple such as XCloud
- Provide a basic template for building SwiftUI apps using SwiftData
- Use Apple's Model-View as the architecture, similar to this WWDC video: https://developer.apple.com/videos/play/wwdc2019/226/
- This project is not meant to cover all best practices but effort was made to get there

# Demo

Light | Dark
--- | ---
<img width="200" alt="dark-mode" src="https://github.com/user-attachments/assets/1ed27f31-5b17-4aaf-b475-eb7c43f8c3ae" /> | <img width="200" alt="light-mode" src="https://github.com/user-attachments/assets/0e93aad1-fa37-4193-9f54-7bd4b304a2c3" />

Easy to use | Collapsible | Clear All Past Due
--- | --- | ---
![easytodo200](https://github.com/user-attachments/assets/986a47d5-9e5f-483e-9c22-3caa06eb915d) | ![collapsible](https://github.com/user-attachments/assets/4222082f-60d1-49d8-a225-8aac706340fb) | ![clearallpastdue](https://github.com/user-attachments/assets/f8ed3074-8813-4915-9fc4-2c720a8c10d5)

History | Edit & Delete
--- | ---
<img width="200" alt="completed-history" src="https://github.com/user-attachments/assets/5b2dcaa4-f0b4-456d-a1da-9f764aaa8763" /> | ![edit](https://github.com/user-attachments/assets/f86b7559-ab4a-4555-ab7b-653a9032f57b)

# Coding Guidelines
Primarily follows the rules set by [Swift.org](https://www.swift.org/documentation/api-design-guidelines/)

- File names for extensions are prefixed by `+` | Example: `+Date.swift`, `+Calendar.swift`
- Use the `View` postfix for clarity | Example: `NewTodoView` instead of `NewTodo`
- In most cases, view components can just be written as is | Example: `TodoListRow`, `TodoListTable`
- Be restrictive with access control. Variables in views should be labelled as `private var` if only used within the scope, or `fileprivate var` if only used within the file.
- `.forEach()` over `for i in j {}`
- For closure variables, use `on + functionName` | Example: onSubmit, onShowAll , onCollapseAll

# Known Issues
- SwiftUI's DatePicker may toggle between different date formats when picking dates. [stackoverflow](https://stackoverflow.com/questions/66090210/swiftui-datepicker-jumps-between-short-and-medium-date-formats-when-changing-the)
- TodaySectionData.evaluate(:) will cause lagging with large sample sizes
