#ifndef SENSOR2_H
#define SENSOR2_H

typedef struct {
    short value;  /* 16-bit integer */
} sensor2_data_t;

void sensor2_init(void);
sensor2_data_t sensor2_read(void);

#endif // SENSOR2_H
