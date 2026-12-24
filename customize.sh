ui_print "*******************************"
ui_print "   Installing Your Module      "
ui_print "       By: @MIMO           "
ui_print "*******************************"

ui_print "- Installing modified configs..."

# Thermal Remover v2 permissions
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/system/vendor/etc/thermal_info_config.json" 0 0 0644 u:object_r:vendor_configs_file:s0
set_perm "$MODPATH/system/vendor/etc/thermal_info_config_charge.json" 0 0 0644 u:object_r:vendor_configs_file:s0
