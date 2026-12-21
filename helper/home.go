package main

import (
	"flag"
	"fmt"
	"io"
)

type HomeOpts struct {
	spec *string
}

func NewHomeOpts(f *flag.FlagSet) (o HomeOpts) {
	o.spec = f.String("spec", "", "Specialisation to build")
	return o
}

type SubcommandHome struct {
	flags *flag.FlagSet
	HomeOpts
}

func NewSubcommandHome() (s SubcommandHome) {
	s.flags = NewFlagSet(s.Name())
	s.HomeOpts = NewHomeOpts(s.flags)
	return s
}

func (s SubcommandHome) Name() string {
	return "home"
}

func (s SubcommandHome) Usage() string {
	return "Build and apply home-manager config"
}

func (s SubcommandHome) Run() error {
	if err := Home(*s.spec); err != nil {
		return err
	}
	return nil
}

func (s SubcommandHome) PrintDefaults(output io.Writer) {
	s.flags.SetOutput(output)
	s.flags.PrintDefaults()
}

func (s SubcommandHome) Parse(args []string) {
	s.flags.Parse(args)
}

func Home(spec string) error {
	fmt.Println("\033[1;34mBuilding home-manager config...\033[0m")

	opts := ""
	if spec != "" {
		opts += fmt.Sprintf(" -s %s", spec)
	}

	cmd := fmt.Sprintf("nh home switch%s", opts)

	if err := Run(cmd); err != nil {
		return err
	}

	return nil
}
