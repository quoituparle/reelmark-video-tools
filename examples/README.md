# A home video inventory for digitized tapes

[View the example spreadsheet](home-video-inventory.csv) or [download a blank CSV and see the step-by-step guide](https://reelmark.nimlark.com/home-video-inventory-template). The sample entries are fictional. The worksheet works without installing Reelmark.

One file can hold several events. Keep one row per scene. In the example, A01 has two rows with different dates. A02 has no known date. Import the original stamp column as text so your spreadsheet preserves ambiguous dates.

## Check a time with the video tools

From the folder containing the example file name, use a local FFmpeg installation with PNG support to export a single frame. Replace the example filename with your own. The command refuses to replace an existing output file.

```powershell
ffmpeg -n -ss 00:01:35 -i "Tape-01.mp4" -frames:v 1 "A01-00h01m35s.png"
```

If a date only appears briefly, inspect adjacent frames in your video player. The [date stamp guide](https://reelmark.nimlark.com/vhs-date-stamps#ambiguous) explains what to record if the day and month could be reversed. The [scene search example](https://reelmark.nimlark.com/find-home-video-scenes#example) shows why a second result can be a better match.

Keep the filled worksheet and stills private. Do not upload family photos, file paths or names to the repository.
