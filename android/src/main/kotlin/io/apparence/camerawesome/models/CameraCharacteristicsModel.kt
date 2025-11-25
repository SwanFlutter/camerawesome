package io.apparence.camerawesome.models

data class CameraCharacteristicsModel(
    val sensorOrientation: Int,
    val lensFacing: Int,
    val flashAvailable: Boolean
)
