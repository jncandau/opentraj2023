\name{CreateStartPoints}
\alias{CreateStartPoints}
\title{HYSPLIT Start Points from Defoliation Polygons}
\description{
Builds annual sets of HYSPLIT start points from spruce budworm defoliation polygons.
}
\usage{
CreateStartPoints(in.dir, out.dir = "output/hysplit_start_points",
  years = 2014:2019, fine.res = 1000, point.res = 5000,
  heights = c(100, 200, 300, 500, 750, 1000), min.severity = 1,
  grid.crs = "EPSG:3978")
}
\arguments{
  \item{in.dir}{Folder with the files \code{AnnualDefoliation_<YEAR>.shp}, which have a field \code{Severity} (Light, Moderate, Moderate-to-Severe or Severe).}
  \item{out.dir}{Output folder, created if needed.}
  \item{years}{Years to process.}
  \item{fine.res}{Resolution used to rasterize the polygons, in metres.}
  \item{point.res}{Resolution of the start-point grid, in metres. Must be a multiple of \code{fine.res}.}
  \item{heights}{Release heights, in metres above ground level.}
  \item{min.severity}{Lowest severity code kept, from 1 (Light) to 4 (Severe).}
  \item{grid.crs}{Projected coordinate system of the grids, in metres.}
}
\details{
A fine cell is defoliated if its centre falls inside a polygon. Each coarse cell with at least one defoliated fine cell gives one start point, at its centre, weighted by the number of defoliated fine cells. This number is the area in km2 (\code{weight_km2} and the other \code{km2} columns) only when \code{fine.res} is 1000.

On a computer without internet access, such as some cluster nodes, terra can fail with "transformation produced no valid coordinates" because it tries to download grid files. If so, run \code{terra::projNetwork(FALSE)} first.
}
\value{
A data frame with the number of points, of starts and the defoliated area per year, returned invisibly. The rasters, the tables \code{hysplit_points_<YEAR>.csv} and the start files \code{hysplit_starts_<YEAR>_<HEIGHT>m.txt} are written to \code{out.dir}.
}
\author{
Jean-Noel Candau
}
\seealso{
\code{\link{FlagNamDomain}}, \code{\link{ConvertTdump}}
}
\examples{
\dontrun{
CreateStartPoints("defoliation", "start_points", years = 2014:2015)
}
}
