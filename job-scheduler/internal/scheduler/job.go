package scheduler

import "time"

type Job struct {
	id          uint64
	Message     string
	scheduledAt time.Time
}
