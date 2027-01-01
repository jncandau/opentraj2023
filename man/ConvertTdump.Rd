\name{ConvertTdump}
\alias{ConvertTdump}
\title{Convert HYSPLIT tdump Files to GeoParquet}
\description{
Converts the HYSPLIT trajectories of one day to two GeoParquet datasets: hourly positions (points) and trajectories (lines).
}
\usage{
ConvertTdump(input, points.csv, out.root, points.per.run = 1000L)
}
\arguments{
  \item{input}{File \code{tdump_<YEAR>_<YYYYMMDD>.tar.gz}, or a folder with a name of that form that holds the extracted files \code{tdump_<YYYYMMDD>_<HHMM>UTC_<HEIGHT>m_b<BATCH>}.}
  \item{points.csv}{Table \code{hysplit_points_<YEAR>.csv} written by \code{\link{CreateStartPoints}}.}
  \item{out.root}{Output folder.}
  \item{points.per.run}{Number of start points in each HYSPLIT run (batch).}
}
\details{
Needs the package arrow. The column names, and the way each trajectory is matched to its start point, are described at the top of \code{R/ConvertTdump.R} in the package source.
}
\value{
The output folder, returned invisibly.
}
\author{
Jean-Noel Candau
}
\seealso{
\code{\link{CreateStartPoints}}, \code{\link{FlagNamDomain}}
}
\examples{
\dontrun{
ConvertTdump("tdump_2014_20140621.tar.gz",
  "start_points/hysplit_points_2014.csv", "parquet")
}
}
