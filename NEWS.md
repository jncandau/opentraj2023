# opentraj2023 2.0.0 (2026-12-31)

Changes from opentraj 1.0, by Jean-Noël Candau:

* The package is now called opentraj2023.
* The retired packages rgdal and maptools are no longer needed. Projections go
  through sp and sf, and the azimuth in `Df2SpLinesDf()` is computed by the package.
* New functions for spruce budworm moth dispersal, adapted from the scripts of the
  BUDDS repository: `CreateStartPoints()`, `FlagNamDomain()` and `ConvertTdump()`.
* `ConvertTdump()` needs the package arrow, which is optional.
* Fixed: `ProcTraj()` failed with its default reanalysis meteorological data.
* Fixed: the distance in `Df2SpLinesDf()` was measured to the fourth point of each
  trajectory instead of the last one.
* Fixed: `PlotBgMap()` drew the background map in longitude/latitude even when the
  trajectories were projected.
