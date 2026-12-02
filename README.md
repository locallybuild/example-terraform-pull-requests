```
ooooo                                      oooo  oooo              
`888'                                      `888  `888              
 888          .ooooo.   .ooooo.   .oooo.    888   888  oooo    ooo 
 888         d88' `88b d88' `"Y8 `P  )88b   888   888   `88.  .8'
 888         888   888 888        .oP"888   888   888    `88..8'
 888       o 888   888 888   .o8 d8(  888   888   888     `888'
o888ooooood8 `Y8bod8P' `Y8bod8P' `Y888""8o o888o o888o     .8'
                                                       .o..P'
                                                       `Y8P'
```

# Example: Comparing Terraform pull requests with Locally

This example uses [Locally](https://locally.build) in GitHub Actions to show what merging a pull request would change, before it's merged. On every pull request, we'll be:

* Launching Locally using the `locallybuild/setup-locally@v1` GitHub Action.
* Deploying `main`'s Terraform configuration (a Resource Group, a Storage Account, a Container and a Queue, in [`main.tf`](./main.tf)) into Locally, and uploading a file as the app would.
* Taking a [Locally Snapshot](https://locally.build/docs/features/locally-snapshots) of everything in Locally.
* Applying the pull request's Terraform configuration on top, using `main`'s Terraform state.
* Comparing what's in Locally now with the snapshot, and commenting on the pull request with what's different.
* Labelling the pull request `breaking change` when it removes something that `main` has.

On every push to `main`, the workflow checks the configuration deploys.

You can find the workflow in [`.github/workflows/terraform.yml`](./.github/workflows/terraform.yml), and see it running in [this repository's pull requests](https://github.com/locallybuild/example-terraform-pull-requests/pulls?q=is%3Apr).

## Using this in your own repository

* Configure OIDC for GitHub Actions against your Locally Team, as described in [the `setup-locally` README](https://github.com/locallybuild/setup-locally#oidc-configuration-for-a-teamuser-obtaining-team-uuid-or-user-uuid), and set the Team's UUID as the `LOCALLY_TEAM_UUID` repository variable.
* Create a `breaking change` label in your repository.

Snapshots need the Standard plan or above.
