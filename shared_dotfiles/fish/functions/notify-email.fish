function notify-email --description 'Email myself a message'
    set -l usage "Usage: notify-email SUBJECT [MESSAGE]
  SUBJECT  email subject (required)
  MESSAGE  email body (default: Done)
Example: notify-email 'Backup finished' 'restic completed without errors'"

    if contains -- -h $argv; or contains -- --help $argv
        echo $usage
        return 0
    end

    if test (count $argv) -lt 1
        echo "notify-email: missing SUBJECT" >&2
        echo $usage >&2
        return 1
    else if test (count $argv) -gt 2
        echo "notify-email: too many arguments ("(count $argv)" given, max 2). Quote multi-word text." >&2
        echo $usage >&2
        return 1
    end

    if not set -q RESEND_API_KEY
        echo "notify-email: RESEND_API_KEY is not set" >&2
        return 1
    end

    set -l subject $argv[1]
    set -l msg Done
    set -q argv[2]; and set msg $argv[2]

    set -l body (jq -n \
        --arg subject "$subject" \
        --arg msg "$msg" \
        '{from: "Alerts <alerts@leoums.dev>", to: ["lynnfavor7@gmail.com"], subject: $subject, text: $msg}')

    if not curl -sf -X POST https://api.resend.com/emails \
            -H "Authorization: Bearer $RESEND_API_KEY" \
            -H "Content-Type: application/json" \
            -d "$body" >/dev/null
        echo "notify-email: failed to send email" >&2
        return 1
    end
end
