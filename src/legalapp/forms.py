"""
Filename: forms.py
Title: M2_Prj_1
Description: Secure the CrackedVault Web App
Author: Colorado Online
Student Name: [Enter your full name here]
"""
from flask_wtf import FlaskForm
from wtforms import StringField, PasswordField, TextAreaField, SubmitField, validators
from wtforms.validators import DataRequired, Regexp

class LoginForm(FlaskForm):
    username = StringField('Username', validators=[DataRequired()])
    password = PasswordField('Password', validators=[DataRequired()])
    submit = SubmitField('Confirm')

class CasesQueryForm(FlaskForm):
    status = StringField('Status')
    submit = SubmitField('Confirm')
