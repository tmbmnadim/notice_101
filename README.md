# Notice 101
## About
A flutter application showing notice to students about their classes. This is an assesment project from 10 Minute School for hiring Jr. Product Engineer (Flutter)

## Prompts:
* Research good UI/UX practices online, then use the findings, the mood/palette (#0891B2 #E6F6FA #0F2530 #E5484D) and the wireframe image to have Opus produce a plan for developing the UI. Enabled/disabled (unread/read) items must be noticeable even without colour.
* Start executing the UI plan by creating the theme and connecting it to `notice_app.dart`. Add the other necessary texts to the locale asset files (two basic strings already exist). Create the `Notice` entity and `NoticeModel` following the provided mock JSON response (5 notices, English and Bangla fields, `published_at`, `is_read`) so there is dummy data for the UI. Ask questions first if anything is unclear. (Answers: fix the stray spaces in the Bangla text; `published_at` becomes a UTC ISO-8601 datetime string; use the `google_fonts` package for fonts.)
* The mock and the data source are done. Create the repository and use cases. Also create a `notices_local_source` that saves the read state per notice id (e.g. `prefs.setString('notice_read_state', jsonEncode({id: is_read}))`). The repository reads it when fetching notices and overrides the incoming `is_read` before passing data to the use case. `markAllAsRead` / `markAsRead` save the notice ids to local storage. When the app opens, the repository keeps a cache of the read state.
* Use `lib/core/di/di.dart` to inject the dependencies up to the notifiers, then complete the notifier methods by calling the use cases.
