import jenkins.model.*
import hudson.security.*

def instance = Jenkins.get()
if (!(instance.getSecurityRealm() instanceof HudsonPrivateSecurityRealm)) {
    def realm = new HudsonPrivateSecurityRealm(false)
    realm.createAccount('admin', 'tasp-jenkins-2026')
    instance.setSecurityRealm(realm)
    def strategy = new FullControlOnceLoggedInAuthorizationStrategy()
    strategy.setAllowAnonymousRead(false)
    instance.setAuthorizationStrategy(strategy)
    instance.save()
    println('[init] security configured: admin user + logged-in-only access')
} else {
    println('[init] security already configured')
}
