#!/bin/bash
# FFmpeg runner script with proper library paths

export DYLD_LIBRARY_PATH="$(pwd)/libavutil:$(pwd)/libavcodec:$(pwd)/libavformat:$(pwd)/libavdevice:$(pwd)/libavfilter:$(pwd)/libswscale:$(pwd)/libswresample"

case "$(basename "$0")" in
    "run_ffmpeg.sh")
        if [ "$1" = "ffmpeg" ]; then
            shift
            exec ./ffmpeg "$@"
        elif [ "$1" = "ffprobe" ]; then
            shift
            exec ./ffprobe "$@"
        elif [ "$1" = "ffplay" ]; then
            shift
            exec ./ffplay "$@"
        else
            echo "Usage: $0 {ffmpeg|ffprobe|ffplay} [options...]"
            exit 1
        fi
        ;;
    *)
        # If script is symlinked as ffmpeg, ffprobe, or ffplay
        exec "./$(basename "$0")" "$@"
        ;;
esac
