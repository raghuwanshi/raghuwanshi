#!/usr/bin/env bash
set -euo pipefail

# Default configuration values
DEFAULT_OUTPUT="output.txt"
DEFAULT_VERBOSE=false
DEFAULT_DRY_RUN=false
DEFAULT_PATH="."

# Initialize variables with defaults
output_file="$DEFAULT_OUTPUT"
verbose="$DEFAULT_VERBOSE"
dry_run="$DEFAULT_DRY_RUN"
target_path="$DEFAULT_PATH"
path_set=false

usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS] [PATH]

Description:
  Brief description of what this script does.

Arguments:
  PATH                    Target directory or file path (default: $DEFAULT_PATH)

Options:
  -o, --output <file>     Specify output file name (default: $DEFAULT_OUTPUT)
  -v, --verbose           Enable verbose logging (default: $DEFAULT_VERBOSE)
  -n, --dry-run           Simulate actions without making changes (default: $DEFAULT_DRY_RUN)
  -h, --help              Display this help message and exit

Examples:
  $(basename "$0") -vn ./src
  $(basename "$0") -vo custom.log /var/log
  $(basename "$0") --output=custom.log --verbose ./src
EOF
}

# Parse command-line arguments
while [[ $# -gt 0 ]]; do
    case "$1" in
        # Expand clustered short flags (e.g., -vno file -> -v -n -o file)
        -[!-][!-]*)
            cluster="${1#-}"
            shift
            expanded=()
            for (( i=0; i<${#cluster}; i++ )); do
                expanded+=("-${cluster:i:1}")
            done
            set -- "${expanded[@]}" "$@"
            continue
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        -o|--output)
            if [[ -n "${2:-}" && ! "$2" =~ ^- ]]; then
                output_file="$2"
                shift 2
            else
                echo "Error: Option '$1' requires a non-empty argument." >&2
                exit 1
            fi
            ;;
        --output=*)
            output_file="${1#*=}"
            if [[ -z "$output_file" ]]; then
                echo "Error: Option '--output=' requires a non-empty argument." >&2
                exit 1
            fi
            shift
            ;;
        -v|--verbose)
            verbose=true
            shift
            ;;
        -n|--dry-run)
            dry_run=true
            shift
            ;;
        --)
            shift
            break
            ;;
        -*)
            echo "Error: Unknown option '$1'" >&2
            echo "Run '$(basename "$0") --help' for usage." >&2
            exit 1
            ;;
        *)
            if [[ "$path_set" == true ]]; then
                echo "Error: Unexpected extra argument '$1'" >&2
                exit 1
            fi
            target_path="$1"
            path_set=true
            shift
            ;;
    esac
done

# Handle any remaining positional arguments after '--'
if [[ $# -gt 0 ]]; then
    if [[ "$path_set" == true ]]; then
        echo "Error: Unexpected extra argument '$1'" >&2
        exit 1
    fi
    target_path="$1"
    path_set=true
    shift
fi

# --- Main Script Logic ---
if [[ "$verbose" == true ]]; then
    echo "[INFO] Verbose mode enabled"
    echo "[INFO] Dry run     : $dry_run"
    echo "[INFO] Output file : $output_file"
    echo "[INFO] Target path : $target_path"
fi

if [[ ! -e "$target_path" ]]; then
    echo "Error: Path '$target_path' does not exist." >&2
    exit 1
fi

echo "Processing '$target_path' -> '$output_file'..."

