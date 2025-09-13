# 🎬 MovieLens Data Analysis Using R

## 📊 Project Overview

This repository contains a comprehensive data analysis project using the **MovieLens dataset**, conducted entirely in **R**. The project explores patterns in user movie ratings, genre popularity, and collaborative filtering to understand viewer preferences and provide movie recommendations. This analysis demonstrates proficiency in data manipulation, visualization, and statistical analysis using the R programming language and its powerful ecosystem of packages.

## 🎯 Objectives

- **Exploratory Data Analysis (EDA)**: Uncover patterns and trends in movie ratings and user behavior.
- **Genre Analysis**: Identify the most popular and highest-rated movie genres.
- **Temporal Analysis**: Examine how ratings and movie releases vary over time.
- **User Behavior Analysis**: Understand rating patterns across different user demographics.
- **Recommendation Insights**: Lay the groundwork for a recommendation system using collaborative filtering techniques.
- **Data Visualization**: Create informative and compelling visualizations to communicate findings effectively.

## 📁 Dataset

The project uses the **MovieLens dataset** (likely the 100k or 1M version), which contains:

- **Ratings**: User-provided ratings (1-5 scale) for movies
- **Movies**: Movie metadata including title, release year, and genres
- **Users**: Anonymous user demographic information (age, gender, occupation, zip code)
- **Tags**: User-generated tags applied to movies (if available)

## 🛠️ Tools & Technologies Used

- **Programming Language**: R
- **IDE**: RStudio
- **Data Manipulation**: dplyr, tidyr, data.table
- **Data Visualization**: ggplot2, plotly, ggpubr
- **Date Handling**: lubridate
- **Text Processing**: stringr
- **Recommendation Algorithms**: recommenderlab
- **Markdown Reporting**: R Markdown / Quarto

## 📈 Project Workflow

### 1. Data Loading & Preprocessing
- Loading multiple dataset files into R data frames
- Handling missing values and data quality issues
- Merging tables to create analysis-ready datasets
- Data type conversions and feature engineering

### 2. Exploratory Data Analysis (EDA)
- **Rating Distribution**: Analysis of rating frequencies and patterns
- **Genre Popularity**: Which genres receive the most ratings and highest scores
- **Temporal Trends**: Rating behavior over time and release year patterns
- **User Analysis**: Rating patterns by user demographics (age, gender, occupation)
- **Movie Analysis**: Characteristics of highly-rated vs. poorly-rated movies

### 3. Advanced Analysis
- **Collaborative Filtering**: User-item matrix creation and similarity analysis
- **Association Rules**: Which genres frequently appear together in user preferences
- **Rating Prediction**: Basic predictive modeling of user ratings
- **Top-N Recommendations**: Generating movie recommendations for users

### 4. Visualization
- Rating distribution histograms and density plots
- Genre popularity bar charts and heatmaps
- Temporal trend line graphs
- User demographic comparison plots
- Geographic visualizations (if location data is used)

## 📊 Key Analysis Areas

### 1. Rating Analysis
- Overall rating distribution and statistics
- Rating patterns by time of day or day of week
- Comparison of average ratings across different segments

### 2. Genre Analysis
- Most frequently rated genres
- Highest rated genres
- Genre combinations and correlations
- Temporal trends in genre popularity

### 3. User Behavior
- Rating frequency by user demographics
- Rating patterns by occupation and age groups
- Analysis of prolific vs. occasional raters

### 4. Temporal Patterns
- Rating activity over time
- Relationship between movie age and ratings
- Seasonal patterns in rating behavior

### 5. Recommendation Insights
- User similarity analysis
- Item-based collaborative filtering
- Evaluation of recommendation approaches

## 🚀 Key Findings (Examples)

Based on the analysis, the project likely reveals:
- **Rating Bias**: Users tend to avoid extreme ratings (1 or 5)
- **Genre Preferences**: Dramas and comedies receive the most ratings, while documentaries receive the highest average ratings
- **Temporal Patterns**: Increased rating activity on weekends and holidays
- **Demographic Differences**: Different age groups show distinct genre preferences
- **Prolific Raters**: A small percentage of users contribute the majority of ratings

## 📁 Repository Structure

```
├── data/
│   ├── raw/                    # Original MovieLens dataset files
│   └── processed/              # Cleaned and merged datasets
├── scripts/
│   ├── 01_data_cleaning.R      # Data loading and preprocessing
│   ├── 02_eda.R               # Exploratory data analysis
│   ├── 03_visualization.R     # Visualization code
│   └── 04_recommendation.R    # Recommendation system code
├── output/
│   ├── figures/               # Generated visualizations
│   └── reports/               # Analysis reports
├── movie_lens_analysis.Rmd    # R Markdown report
├── movie_lens_analysis.html   # Knitted HTML report
├── requirements.R             # R package dependencies
└── README.md                  # This file
```

## 🚀 How to Use This Project

### Prerequisites
- R (version 4.0+ recommended)
- RStudio (optional but recommended)

### Installation & Setup
1. **Clone the repository**:
   ```bash
   git clone https://github.com/tanvirhasan010/Movie-Lens-Data-Analysis-Using-R.git
   cd Movie-Lens-Data-Analysis-Using-R
   ```

2. **Install required R packages**:
   ```r
   # Run in R console
   source("requirements.R")
   # Or install manually:
   # install.packages(c("dplyr", "ggplot2", "recommenderlab", "lubridate", "tidyr"))
   ```

3. **Download the MovieLens dataset** (if not included):
   - The code may include instructions to download the dataset automatically
   - Or you may need to download it from https://grouplens.org/datasets/movielens/

4. **Run the analysis**:
   - Execute scripts in order from the `scripts/` directory
   - Or open and knit the R Markdown file to generate a complete report

### For Quick Exploration
- Open `movie_lens_analysis.Rmd` in RStudio and click "Knit" to generate the full report
- Run individual script files in sequence to reproduce the analysis step-by-step

## 📊 Sample Visualizations

The project includes various visualizations such as:
- Rating distribution histogram
- Genre popularity bar plot
- Temporal trend line graphs
- User demographic comparison plots
- Heatmaps of rating patterns

## 🤝 Contributing

This is a portfolio project, but feedback and suggestions are welcome! If you have ideas for improvement:
1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Open a pull request

## 📄 License

This project uses the MovieLens dataset which is licensed for research use. Please refer to the MovieLens terms of use at https://grouplens.org/datasets/movielens/

## 👨‍💻 Author: Md Tanvir Hasan
- GitHub: [@tanvirhasan010](https://github.com/tanvirhasan010)

## 🙏 Acknowledgments

- **GroupLens Research** for providing the MovieLens dataset
- The R community for developing and maintaining excellent data science packages
- Instructors and resources that inspired this analysis

