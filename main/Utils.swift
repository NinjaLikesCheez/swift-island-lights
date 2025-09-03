func esp_error_check(_ error: esp_err_t) {
	guard error == ESP_OK else {
		print("ERROR: - due to Swift Embedded I can't tell you where :)")
		exit(1)
	}
}
