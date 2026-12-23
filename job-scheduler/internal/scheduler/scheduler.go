package scheduler

import "time"

type Scheduler struct {
	nextAvailableID uint64
}

func (s *Scheduler) CreateJob(msg string, scheduledAt time.Time) Job {
	j := Job{
		id:          s.nextAvailableID,
		Message:     msg,
		scheduledAt: scheduledAt,
	}

	s.nextAvailableID += 1

	return j
}
