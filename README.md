
# EcoTrendR
# EcoTrendR
### Environmental Data Analysis and Trend Tools

**EcoTrendR** is an R package designed to simplify the analysis of environmental and climate data. It provides tools for calculating descriptive statistics, aggregating observations over time, identifying environmental trends, examining correlations, and visualizing environmental measurements.

The package is intended for students, researchers, and anyone interested in exploring environmental datasets using R.

## Features

EcoTrendR provides six primary functions:

| Function | Description |
|---|---|
| `eco_summary()` | Calculates descriptive statistics for selected environmental variables. |
| `eco_monthly()` | Aggregates daily environmental observations into monthly averages or totals. |
| `eco_trend()` | Uses linear regression to identify long-term environmental trends. |
| `eco_correlations()` | Calculates correlations between environmental variables. |
| `eco_plot()` | Creates time-series visualizations of environmental measurements. |
| `eco_correlation_plot()` | Creates heatmaps to visualize relationships between environmental variables. |

The package also includes a custom S3 class, `eco_trend`, with a dedicated print method for displaying regression results.

## Installation

EcoTrendR can be installed directly from GitHub using the `remotes` package.

```r
install.packages("remotes")

remotes::install_github("JPom095/EcoTrendR")
```

Load the package:

```r
library(EcoTrendR)
```

## Functions and Examples

### 1. Descriptive Statistics

`eco_summary()` calculates descriptive statistics for selected environmental variables, including the mean, median, standard deviation, minimum, and maximum.

```r
eco_summary(
  data = environmental_data,
  variables = c("TMAX", "TMIN", "AWND", "PRCP")
)
```

### 2. Monthly Aggregation

`eco_monthly()` converts daily environmental observations into monthly statistics.

By default, variables are averaged. Variables specified in `totals` are summed instead. This is useful for calculating monthly precipitation totals rather than average daily precipitation.

```r
monthly_data <- eco_monthly(
  data = environmental_data,
  date = "DATE",
  variables = c("TMAX", "TMIN", "AWND", "PRCP"),
  totals = "PRCP"
)
```

### 3. Environmental Trend Analysis

`eco_trend()` fits a linear regression model to investigate changes in an environmental variable over time.

The function returns an S3 object containing the estimated annual trend, R-squared, p-value, observation count, and regression model.

```r
temperature_trend <- eco_trend(
  data = environmental_data,
  date = "DATE",
  variable = "TMAX"
)

temperature_trend
```

The custom `print.eco_trend()` method displays the regression results in a readable format.

### 4. Correlation Analysis

`eco_correlations()` calculates relationships between selected environmental variables.

Three correlation methods are supported:

- Pearson
- Spearman
- Kendall

```r
eco_correlations(
  data = environmental_data,
  variables = c("TMAX", "TMIN", "AWND", "PRCP"),
  method = "pearson"
)
```

### 5. Environmental Time-Series Visualization

`eco_plot()` creates a time-series line graph of an environmental variable.

```r
eco_plot(
  data = monthly_data,
  date = "month",
  variable = "TMAX",
  title = "Monthly Maximum Temperature"
)
```

### 6. Correlation Heatmap

`eco_correlation_plot()` generates a heatmap displaying correlations between environmental variables.

```r
eco_correlation_plot(
  data = environmental_data,
  variables = c("TMAX", "TMIN", "AWND", "PRCP"),
  method = "pearson",
  title = "Environmental Correlations"
)
```

## Example Workflow

The following example demonstrates how the package functions can be used together to investigate environmental data.

```r
# Load the package
library(EcoTrendR)

# Calculate descriptive statistics
eco_summary(
  environmental_data,
  c("TMAX", "TMIN", "AWND", "PRCP")
)

# Aggregate observations by month
monthly_data <- eco_monthly(
  environmental_data,
  date = "DATE",
  variables = c("TMAX", "TMIN", "AWND", "PRCP"),
  totals = "PRCP"
)

# Investigate long-term temperature trends
temperature_trend <- eco_trend(
  environmental_data,
  date = "DATE",
  variable = "TMAX"
)

print(temperature_trend)

# Examine correlations
eco_correlations(
  environmental_data,
  c("TMAX", "TMIN", "AWND", "PRCP")
)

# Visualize monthly temperature
eco_plot(
  monthly_data,
  date = "month",
  variable = "TMAX"
)

# Generate a correlation heatmap
eco_correlation_plot(
  environmental_data,
  c("TMAX", "TMIN", "AWND", "PRCP")
)
```

*Note: `environmental_data` represents a user-provided data frame containing the specified date and environmental variable columns.*

## Dependencies

EcoTrendR uses the following R packages:

- **ggplot2**: Environmental data visualizations.
- **stats**: Statistical calculations, correlations, and linear regression.
- **testthat**: Automated package testing (development dependency).

## Testing

EcoTrendR includes automated tests using the `testthat` framework.

Tests can be executed during package development using:

```r
devtools::test()
```

The package has also been evaluated using:

```r
devtools::check()
```

The current development version completes package checking with zero errors, warnings, and notes.

## License

EcoTrendR is distributed under the MIT License.

## Author

Josiah Pomeroy

GitHub: [JPom095](https://github.com/JPom095)

## AI Use Statement

ChatGPT was used as an AI assistance tool during the development of EcoTrendR. It assisted with brainstorming package functionality, suggesting R code implementations, troubleshooting errors, and drafting documentation. The author reviewed, modified, implemented, and tested the package code, conducted the environmental data analysis, and made the final decisions regarding package functionality and design.
