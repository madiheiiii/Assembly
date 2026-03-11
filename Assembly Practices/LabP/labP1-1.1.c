/* Name: Madiheh Mirtorabi, ID: 221276373 */
#include <stdio.h>
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "driver/gpio.h"
#include "esp_log.h"
#include "led_strip.h"
#include "sdkconfig.h"

#define BLINK_GPIO 8

static led_strip_handle_t led_strip;

void app_main() {
    // Configure LED strip
    led_strip_config_t strip_config = {
        .strip_gpio_num = BLINK_GPIO,
        .max_leds = 1,
    };
    
    // For ESP-IDF v5.x, use this simplified RMT config
    led_strip_rmt_config_t rmt_config = {
        .resolution_hz = 10 * 1000 * 1000,
        // flags_with_dma is removed in v5.x
    };
    
    ESP_ERROR_CHECK(led_strip_new_rmt_device(&strip_config, &rmt_config, &led_strip));
    ESP_ERROR_CHECK(led_strip_clear(led_strip));
    
    while (1) {
        // Red ON
        ESP_ERROR_CHECK(led_strip_set_pixel(led_strip, 0, 255, 0, 0));
        ESP_ERROR_CHECK(led_strip_refresh(led_strip));
        vTaskDelay(1000 / portTICK_PERIOD_MS);
        
        // OFF
        ESP_ERROR_CHECK(led_strip_set_pixel(led_strip, 0, 0, 0, 0));
        ESP_ERROR_CHECK(led_strip_refresh(led_strip));
        vTaskDelay(1000 / portTICK_PERIOD_MS);
    }
}
