# EggTimer2

Timers and alarms for [Alfred](https://www.alfredapp.com/). EggTimer was written by Carl Smith (@CarlosNZ). This fork is kept working on current versions of Alfred and macOS by Duane May (@duanemay). See the [changelog](docs/changelog.txt).

### Basic Usage

The default keyword to use in Alfred is **timer**. In Alfred, set a timer with the following construction:

> **timer _MINUTES Your Reminder_**

For example:

> **timer 30 Game of Thrones time!**

And then, in 30 minutes time…

![](http://78.media.tumblr.com/d8a1b7a3e2a33d44ff78abdcfdb62d5a/tumblr_inline_mgjhkccWHa1qbs6wg.png)

…a notification pops up to tell you that it’s time for the [coolest-ever fictional dwarf](http://t.umblr.com/redirect?z=http%3A%2F%2Fgameofthrones.wikia.com%2Fwiki%2FTyrion_Lannister&t=NWI1ZThiZDMxNTk4M2FhZjljNTkxMzgwN2YzZjgyOWFmNDAzYjdkZSw3azZSTUV2NA%3D%3D&b=t%3AQQrKy8i7VPCWevxKPiooBg&p=http%3A%2F%2Fgeekzone.philosophicalzombie.net%2Fpost%2F40086558091%2Feggtimer&m=1) to start cutting people down to (his) size.

### Additional Features

Here is a very brief summary of some of the other things you can get EggTimer to do. For more detailed information, bring up the Help page by typing **timer help** into Alfred once it’s installed.

*   **timer** (with no additional parameters): Displays a list of currently running timers.
*   **timer every _MINUTES Your Reminder_**: Create an auto-repeating timer.
*   **timer kill**: Stop the last-completed auto-repeating timer.
*   **timer repeat _MINUTES_**: Repeat the last-completed timer. (Omit the **_MINUTES_** to use its previous duration.)
*   **timer snooze**: Repeat the last-completed timer for a preset duration. The default is 9 minutes.
*   **timer snooze _MINUTES_**: Set the snooze duration for future timers. (Omit the **_MINUTES_** to see the current value.)
*   **timer reset**: Cancel all running timers.
*   **timer about**: Shows basic info about EggTimer, including the version number.

## Updates

The workflow updates itself. Once a day, when you use it, it checks this repo's latest GitHub release. If there is a newer version it downloads it and Alfred asks whether to update; your hotkeys and settings are kept. To turn this off, add a workflow variable `AUTO_UPDATE` set to `0`.

Every change pushed to `master` is released automatically as the next patch version (Actions > Release). Run that workflow by hand for a minor or major version.
