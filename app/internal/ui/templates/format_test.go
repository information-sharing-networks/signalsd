package templates

import "testing"

func TestFormatLinkExpiry(t *testing.T) {
	tests := []struct {
		seconds int
		want    string
	}{
		{1800, "30 minutes"},
		{172800, "48 hours"},
		{3600, "1 hour"},
		{60, "1 minute"},
		{90, "90 seconds"},
		{0, "a short time"},
	}
	for _, tt := range tests {
		if got := formatLinkExpiry(tt.seconds); got != tt.want {
			t.Errorf("formatLinkExpiry(%d) = %q, want %q", tt.seconds, got, tt.want)
		}
	}
}
