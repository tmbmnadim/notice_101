# Notice 101
## About
A flutter application showing notice to students about their classes. This is an assesment project from 10 Minute School for hiring Jr. Product Engineer (Flutter)

## How to Run

Latest stable flutter version was used. but with FVM to make sure the version doesn't change during the work in the project. Use `fvm use stable` to initialize fvm and then run `fvm flutter run` to run the project.

## Key Decisions

Clean Architecture is used since it wins on Scallability and maintanance. It takes a little bit of time to initialize the project. Most of the choices were already given with the task. But they were good descisions. I created two feature on for the Notice itself and another to store the settings.

## What I Cut

I tried to complete everything and it took a lot of help to fast forward the development process.

## What I Would Do With More Time

With more time, I'd polish the UI and UX. Move the Locale or Theme change to a separate settings screen. Implement device notification service so the user doesn't have to open the app once in a while to know if theres a new notification. Currently the filter uses existing data, but it would be best to load data from server on filter change. Another thing is the app currently doesn't check internet. Meaning the app would work even if theres no internet connection. I would implement a network observer which would show a snackbar when internet connection goes off.

## Screenshots and Screen Recording

### Screenshots: https://drive.google.com/drive/folders/1OvvcUM-bu3nUo0XWdt83JpSALBtOw2kf?usp=sharing
### Screen Recording: https://drive.google.com/drive/folders/1sPh3zhb7uXnRT4bnxsqtIyLJnVqiybQk?usp=sharing
### App: https://drive.google.com/drive/folders/1DpyLLqOv4-5Ol0MUGAlCQg177DN_JETh?usp=sharing

## Prompts:
* Research good UI/UX practices online, then use the findings, the mood/palette (#0891B2 #E6F6FA #0F2530 #E5484D) and the wireframe image to have Opus produce a plan for developing the UI. Enabled/disabled (unread/read) items must be noticeable even without colour.
* Start executing the UI plan by creating the theme and connecting it to `notice_app.dart`. Add the other necessary texts to the locale asset files (two basic strings already exist). Create the `Notice` entity and `NoticeModel` following the provided mock JSON response (5 notices, English and Bangla fields, `published_at`, `is_read`) so there is dummy data for the UI. Ask questions first if anything is unclear. (Answers: fix the stray spaces in the Bangla text; `published_at` becomes a UTC ISO-8601 datetime string; use the `google_fonts` package for fonts.)
* The mock and the data source are done. Create the repository and use cases. Also create a `notices_local_source` that saves the read state per notice id (e.g. `prefs.setString('notice_read_state', jsonEncode({id: is_read}))`). The repository reads it when fetching notices and overrides the incoming `is_read` before passing data to the use case. `markAllAsRead` / `markAsRead` save the notice ids to local storage. When the app opens, the repository keeps a cache of the read state.
* Use `lib/core/di/di.dart` to inject the dependencies up to the notifiers, then complete the notifier methods by calling the use cases.
* Connect the notifier to the UI. I've created an empty widget, an error widget and the notice list; connect the notifier methods to the notice screen, and call `loadNotices` in the notifier's `build` so the notices are fetched on app open.
* create a new feature for settings and create a local_settings_source that saves current theme and locale in shared preferences and gets it when called and then setup repository, usecase and a notifier to toggle them when needed.
* follow the usecase pattern in the other feature and a usecase should do one thing at most. and simplify the notifier to change the theme simply or explain the need of enqueuing
* add more notices on the json and make all of them unread
