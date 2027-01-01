\name{FlagNamDomain}
\alias{FlagNamDomain}
\title{Exclude Start Points Outside the NAM Grid}
\description{
Flags the start points outside the usable part of the NAM 12 km grid, removes them from the start files, and checks with a 1-hour run that HYSPLIT accepts the others.
}
\usage{
FlagNamDomain(points.dir, met.root, hyts, bdyfiles, years = 2014:2019,
  met.mmdd = "0621", edge.margin = 0.05)
}
\arguments{
  \item{points.dir}{Folder written by \code{\link{CreateStartPoints}}. Its files are updated in place.}
  \item{met.root}{Folder with the files \code{<YEAR>/<YYYYMMDD>_hysplit.t00z.namsa}.}
  \item{hyts}{Path of the HYSPLIT program \code{hyts_std}.}
  \item{bdyfiles}{Path of the HYSPLIT folder \code{bdyfiles}.}
  \item{years}{Years to process.}
  \item{met.mmdd}{Month and day of the meteorological file used, as "MMDD".}
  \item{edge.margin}{Safety margin along the edge of the grid, in grid cells.}
}
\details{
One point too close to the edge of the meteorological grid stops the whole HYSPLIT run. The grid must be Lambert conformal. Needs a Unix-like system.
}
\value{
A data.table with the number of points and the area excluded per year, returned invisibly.
}
\author{
Jean-Noel Candau
}
\seealso{
\code{\link{CreateStartPoints}}, \code{\link{ConvertTdump}}
}
\examples{
\dontrun{
FlagNamDomain("start_points", "NAMS", hyts = "~/hysplit/exec/hyts_std",
  bdyfiles = "~/hysplit/bdyfiles", years = 2014)
}
}
