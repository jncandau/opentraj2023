GreatCircleAzimuth <-
function( from, to ) {
  # Initial great-circle azimuth between two points on a sphere. Replaces
  # gzAzimuth() from the retired package maptools.
  #
  # Args:
  #   from, to: Matrices with two columns, longitude and latitude, in decimal degrees.
  #
  # Results:
  #   Azimuth in degrees from North, between -180 and 180 (positive to the East).

  rad <- pi / 180
  lat1 <- from[, 2] * rad
  lat2 <- to[, 2] * rad
  dlon <- (to[, 1] - from[, 1]) * rad

  azimuth <- atan2(sin(dlon) * cos(lat2),
                   cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dlon)) / rad

  unname(azimuth)
}
