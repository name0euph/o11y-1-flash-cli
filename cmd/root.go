package cmd

import "github.com/spf13/cobra"

func Execute() error {
	root := &cobra.Command{
		Use:   "o11y-1-flash-cli",
		Short: "Grafana O11y-1 Flash を使うための CLI",
		Args:  cobra.NoArgs,
		RunE: func(cmd *cobra.Command, args []string) error {
			return cmd.Help()
		},
	}
	return root.Execute()
}
