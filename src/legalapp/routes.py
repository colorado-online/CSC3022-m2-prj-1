"""
Filename: routes.py
Title: M2_Prj_1
Description: Secure the CrackedVault Web App
Author: Colorado Online
Student Name: [Enter your full name here]
"""
from legalapp import app, db
from legalapp.models import User
from legalapp.forms import LoginForm, CasesQueryForm
from flask import render_template, redirect, url_for, request
from flask_login import login_required, login_user, logout_user, current_user
import bcrypt
import pymysql

@app.route('/')
@app.route('/index')
@app.route('/index.html')
def index(): 
    return render_template('index.html')

@app.route('/users/login', methods=['GET', 'POST'])
def login():
    form = LoginForm()
    if form.validate_on_submit():
        user = User.query.filter_by(username=form.username.data).first()
        if user and bcrypt.checkpw(form.password.data.encode('utf-8'), user.password.encode('utf-8')):
            login_user(user)
            return redirect(url_for('cases'))

    return render_template('login.html', form=form)

@app.route('/users/signout', methods=['GET', 'POST'])
def signout():
    logout_user()
    return redirect(url_for('index'))

@app.route('/cases', methods=['GET', 'POST'])
def cases():
    form = CasesQueryForm()
    results = None

    if form.validate_on_submit():

        # Connect to MySQL
        connection = pymysql.connect(
            host='localhost',
            user='m2prj1',
            password='easy123',
            database='m2prj1db',
            cursorclass=pymysql.cursors.DictCursor
        )

        # retrieve cases of the logged in user (assuming they are a client)
        with connection.cursor() as cursor:
            case_status = form.status.data
            if form.status.data == None or form.status.data == '': 
                case_status = 'open'
            query = f"SELECT case_id, client, attorney, case_type, case_status, description FROM Cases WHERE client = '{current_user.username}' AND case_status = '{case_status}'"
            cursor.execute(query)
            results = cursor.fetchall()

        connection.close()

    return render_template('query_cases.html', form=form, results=results)