# Source after opening the database. Run initdb during maintenance.
# The mount registers its private keysets. The caller owns the connection.
package require ttrek-web-user 3.0.11
proc mount_google_accounts {router connection aeadKeyset macKeyset emailSalt clientId clientSecret origin emailFrom emailRegion} {
    set options [dict create -connection $connection \
        -policy [dict create tenant example db_dialect [::tpersist::db_dialect $connection]] \
        -config [dict create origin $origin enabled_flows password-login,google \
            email_enabled true email_from $emailFrom email_region $emailRegion \
            google_client_id $clientId google_redirect_uri $origin/user/google/callback] \
        -secret_config [dict create aead_keyset $aeadKeyset mac_keyset $macKeyset \
            email_hash_salt $emailSalt google_client_secret $clientSecret]]
    ::ttrek::web::user::mount $router [dict create prefix /user options $options]
}
