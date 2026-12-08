package templates

import "fmt"

// formatLinkExpiry renders a link lifetime in seconds as e.g. "30 minutes" or "48 hours".
func formatLinkExpiry(seconds int) string {
	switch {
	case seconds <= 0:
		return "a short time"
	case seconds%3600 == 0:
		return plural(seconds/3600, "hour")
	case seconds%60 == 0:
		return plural(seconds/60, "minute")
	default:
		return plural(seconds, "second")
	}
}

func plural(n int, unit string) string {
	if n == 1 {
		return fmt.Sprintf("1 %s", unit)
	}
	return fmt.Sprintf("%d %ss", n, unit)
}
