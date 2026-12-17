tf() {
	TF=$(which terraform)
	$TF "$@"
}

function aws_environment () {
	cut -d "-" -f 1 <<< $AWS_PROFILE
}

function workspace () {
	tf workspace show
}

function tfwhich() {
	echo $TF
}

function tfselect () {
	export AWS_PROFILE=$1-admin
	aws sts get-caller-identity --no-cli-pager > /dev/null 2>&1 || aws sso login
	tf workspace select $1 || tf workspace new $1
}

function tfconsole () {
	echo "==> $(basename $TF) console -var-file $(workspace).tfvars"
	tf console -var-file $(workspace).tfvars
}

function tfplan () {
	echo "==> $(basename $TF) plan -var-file $(workspace).tfvars -out $(workspace).plan"
	tf plan -var-file $(workspace).tfvars -out $(workspace).plan
}

function tfapply () {
	echo "==> $(basename $TF) apply $(workspace).plan"
	tf apply $(workspace).plan
}

function tfversion() {
	tf version
}