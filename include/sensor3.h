#ifndef SENSOR3_H
#define SENSOR3_H

typedef struct {
    short value;  /* 16-bit integer */
} sensor3_data_t;

void sensor3_init(void);
sensor3_data_t sensor3_read(void);

#endif // SENSOR3_H
