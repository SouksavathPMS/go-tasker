package service

import (
	"github.com/SouksavathPMS/tasker/internal/lib/job"
	"github.com/SouksavathPMS/tasker/internal/repository"
	"github.com/SouksavathPMS/tasker/internal/server"
)

type Services struct {
	Auth *AuthService
	Job  *job.JobService
}

func NewServices(s *server.Server, repo *repository.Repositories) (*Services, error) {
	authService := NewAuthService(s)

	return &Services{
		Job:  s.Job,
		Auth: authService,
	}, nil
}
