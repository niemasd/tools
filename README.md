This is a collection of command-line tools I wrote to make various repetitive tasks more convenient. They will typically take input from standard input and will output to standard output. I make an effort to not use external libraries so that compilation requires the least possible dependencies. Note that some other tools/scripts I write for other projects use these tools and assume they can be found in your `PATH`.

# Tools

* [`download_m3u8.py`](download_m3u8.py): Download an m3u8 video stream
  * For help message: `python download_m3u8.py -h`
* [`fasta1ln.py`](fasta1ln.py): Convert a multiline FASTA file to one-line
  * For help message: `python fasta1ln.py -h`
* [`suppress_unifurcations.py`](suppress_unifurcations.py): Suppress unifurcations in a given tree
  * Reads tree with unifurcations from STDIN and writes output tree to STDOUT
  * Usage: `suppress_unifurcations.py < UNRESOLVED.tre > RESOLVED.tre`

# Helpful Commands

```bash
# GPU decode, CPU encode:
for %f in (*.m*) do ffmpeg -c:v h264_cuvid -i "%f" -map_metadata -1 -map_chapters -1 -an -c:v libx265 "D:\%~nf.VIDEO_ONLY.mp4"

# GPU decode, GPU encode:
for %f in (*.m*) do ffmpeg -c:v h264_cuvid -i "%f" -map_metadata -1 -map_chapters -1 -an -c:v hevc_nvenc -preset slow "D:\%~nf.VIDEO_ONLY.mp4"

# CPU decode, GPU encode: ***USE THIS***
for %f in (*.m*) do ffmpeg -i "%f" -map_metadata -1 -map_chapters -1 -an -c:v hevc_nvenc -preset slow "D:\%~nf.VIDEO_ONLY.mp4"

# Same as above (CPU decode, GPU encode), but copy all non-video streams (to avoid manual remux after):
for %f in (*.m*) do ffmpeg -i "%f" -map 0 -c copy -c:v hevc_nvenc -preset slow "M:\%~nf.mkv"

# CROP FLAG (place before output video codec):
-vf "crop=out_w:out_h:x:y"

# DEINTERLACE FLAG (place before output video codec):
-vf yadif=1

# SORT FOLDERS IN DESCENDING ORDER OF SIZE IN POWERSHELL:
ls | sort -pr { ls -rec $_ | measure Length -sum | % Sum } -des | select -first 20

# YT-DLP AUTO ENCODE:
yt-dlp -a url.txt --cookies-from-browser firefox --postprocessor-args "-c:v hevc_nvenc -preset slow -c:a copy"

# MP4 TO MP4 FOR GOOGLE PHOTOS BACKUP
for %f in (*.mp4) do (ffmpeg -y -i "%f" -c copy -map 0:v -map 0:a -map 0:s? "D:\%~nf.COPY.mp4" && exiftool -tagsFromFile "%f" -all:all -overwrite_original "D:\%~nf.COPY.mp4")
```
