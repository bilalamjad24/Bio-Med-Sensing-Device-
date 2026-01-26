#ifndef BLE_DRIVER_H
#define BLE_DRIVER_H

#include "sensor1.h"
#include "sensor2.h"
#include "sensor3.h"

void ble_init(void);
void ble_send_sensor_data(const sensor1_data_t *s1, const sensor2_data_t *s2, const sensor3_data_t *s3);

#endif // BLE_DRIVER_H
