#ifndef SENSOR1_H
#define SENSOR1_H

typedef struct {
    short value;  /* 16-bit integer */
} sensor1_data_t;

void sensor1_init(void);
sensor1_data_t sensor1_read(void);

#endif // SENSOR1_H
