# Tracksuit - Data Engineer Technical Test

This repository contains the code and documentation for Tracksuit's Data Engineering technical test, focusing on calculating aggregated metrics for each brand, using survey responses as a data source. The technical stack for this project includes dbt (data build tool) and PostgreSQL.

## Background

### Brand Awareness in the survey context

To measure "awareness" of a brand for a given category, we ask a multi-choice question in a survey like:

```
Which of the following fast-food restaurants are you aware of? You can select more than one.
a. McDonald's
b. Burger King
c. Carl's Jr
d. KFC
e. Mexicali
f. Taco Bell
g. Wendy's
```

### Respondent weight

Each respondent's response is weighted differently, depending on the prevalence of their demographic (for example, if males are overrepresented in the survey, their weights will be less than 1).
To calculate the percentage metric, we use respondent weights rather than respondent counts.

### Percentage metric

We define the awareness percentage as: `The percentage of people qualifying for the category who are aware of the brand when prompted.`
For example, the awareness percentage for Burger King is the percentage given by the sum of the weight of respondents who are aware of Burger King, divided by the total weight of all respondents.


## Requirement

`raw_survey_data` contains the last 6 months worth of survey response data per question type, per brand, per survey month for the category "Cafe".

Based on `raw_survey_data` given, **build one or more reporting models** that produce the following:
- "awareness" percentage for each brand per survey month
- 3-month rolling average for the same metric, also per brand per survey month

You can identify "awareness" by filtering for `question_type`s of `Prompted Awareness`.

Commit and push the code for above reporting models.

## Prerequisites

Before running the code in this repository, ensure you have the following software installed:

- [dbt](https://docs.getdbt.com/docs/introduction)
- [PostgreSQL](https://www.postgresql.org/download/)

You can either install and run dbt and postgres instance separately in your own environment, or choose to follow the below instructions to use the docker container that has the prerequisites installed and configured already.


### Running the project with Docker


You'll first need to build and run the services via Docker (as defined in `docker-compose.yml`):

```bash
$ docker compose build
$ docker compose up
```

or to run without blocking

```bash
$ docker compose up -d
```

The commands above will run a Postgres instance and then build the dbt resources of tracksuit-data-technical-test as specified in the
repository. These containers will remain up and running so that you can:

- Query the Postgres database and the tables created out of dbt models
- Run further dbt commands via dbt CLI

## Building additional or modified data models

Once the containers are up and running, you can still make any modifications in the existing dbt project
and re-run any command to serve the purpose of the modifications.

In order to build your data models, you first need to access the container.

To do so, we infer the container id for `dbt` running container:

```bash
docker ps
```

Then enter the running container:

```bash
docker exec -it <container-id> /bin/bash
```

And finally:

```bash
# Install dbt deps (might not required as long as you have no -or empty- `dbt_packages.yml` file)
dbt deps

# Build seeds
dbt seed --profiles-dir profiles

# Build data models
dbt run --profiles-dir profiles

# Build snapshots
dbt snapshot --profiles-dir profiles

# Run tests
dbt test --profiles-dir profiles
```

Alternatively, you can run everything in just a single command:

```bash
dbt build --profiles-dir profiles
```

## Querying tracksuit-data-technical-test data models on Postgres

In order to query and verify the seeds, models and snapshots created in the dummy dbt project, simply follow the
steps below.

Connect to the database using your favourite SQL client on

h: 127.0.0.1:5422
u: postgres
pwd: postgres

## Additional Notes

Feel free to:
- Move around the files and tweak folder structure as you see fit
- Add documentation / tests that will add value

Reach out if you have any questions or encounter issues during the technical test.

Happy coding!
