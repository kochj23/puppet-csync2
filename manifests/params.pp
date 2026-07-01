#If additional OS versions are to be added eventually for support the config
#path and file will have to be changed to something else.
#
class csync2::params {

  #Some class defaults
  $checkfreq        = '5'
  $default_includes = ['/var/tmp']
  $default_excludes = undef
  $default_auto     = 'none'
  # SECURITY: this module no longer ships a bundled csync2 key. A shared,
  # committed key meant every deployment authenticated its cluster with the
  # same world-known secret. There is intentionally no default; each cluster
  # must supply its own key (generated with `csync2 -k`) via the group's
  # key_source parameter. See files/keys/default.key.example.
  $default_key      = undef

  case $::osfamily {
    'RedHat': {
      $configpath      = '/etc/csync2'
      $configfile      = '/etc/csync2/csync2.cfg'
      $csync2_exec     = '/usr/sbin/csync2'
      $csync2_package  = 'csync2'
      $inotify_package = 'inotify-tools'
    }
    'Debian': {
      $configpath      = '/etc'
      $configfile      = '/etc/csync2.cfg'
      $csync2_exec     = '/usr/sbin/csync2'
      $csync2_package  = 'csync2'
      $inotify_package = 'inotify-tools'
    }
    default: {
      fail("Class['csync2::params']: Unsupported OS: ${::osfamily}")
    }
  }

}
