import jenkins.model.*
import org.jenkinsci.plugins.workflow.job.WorkflowJob
import org.jenkinsci.plugins.workflow.cps.CpsFlowDefinition

def jenkins = Jenkins.get()
def name = 'tasp-devops-deploy'
if (jenkins.getItem(name) == null) {
    def job = jenkins.createProject(WorkflowJob, name)
    job.setDescription('Clone kolia2975/tasp-devops-project from GitHub over SSH and deploy index.html to lab-vm1/lab-vm2 via scp (HAProxy backends)')
    job.setDefinition(new CpsFlowDefinition(new File('/var/jenkins_home/Jenkinsfile').text, true))
    job.save()
    println('[init] created pipeline job: ' + name)
} else {
    println('[init] job already exists: ' + name)
}
