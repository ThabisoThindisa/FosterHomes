
import { useEffect, useState } from 'react';
import styles from '../css/Booking.module.css'

import '../Admin Access/display.css'
import stylesBoxM from '../css/Home.module.css'

import Header from '../SemanticElements/Header'
import NavigationBar from '../SemanticElements/NavBar';
import Footer from '../SemanticElements/Footer'
import { HandleGetList, addEntryRequest } from '../Helpers/HandleRequests'

export default function ManageAdoptions() {
  const [showWorkers, setShowWorkers] = useState([]);
  const [showHomes, setHomes] = useState([]);
  const [applicantId, setApplicantId] = useState(null)
  const [message, setMessage] = useState('');
  const [Display_allPrograms, setAllPrograms] = useState([])
  const [loadingWorkers, setLoadingWorkers] = useState(true)
  const [loadingPrograms, setLoadingPrograms] = useState(true)
  const [loadingHomes, setLoadingHomes] = useState(true)

  //Set up an adoption application
  const [Application, setApplication] = useState({
    social_worker_id: '', //d
    program_id: '', //d
    foster_home_id: '',
    application_date: '', //d
    status: '',
    notes: '' //d

  });

  //-------Load registered users who are available.---------------
  useEffect(() => {
    const getAllSocialWorkers = async () => {
      try {
        const Workers_List = await HandleGetList('/getWorkers');
        setShowWorkers(Array.isArray(Workers_List) ? Workers_List : []);
      } catch (fetchError) {
        console.error(fetchError.message);
        setShowWorkers([]);
        setMessage(fetchError.message);
      } finally {
        setLoadingWorkers(false);
      }
    };

    getAllSocialWorkers();
  }, []);
  //------------------Load available programs---------------
  useEffect(() => {
    const fetchPrograms = async () => {
      try {
        const programsList = await HandleGetList('/getPrograms');
        setAllPrograms(Array.isArray(programsList) ? programsList : []);
      } catch (fetchError) {
        setMessage(fetchError.message);
        setAllPrograms([]);
      } finally {
        setLoadingPrograms(false);
      }
    };
    fetchPrograms();

  }, []);

  //------------------Load the current applicant---------------
  useEffect(() => {
    const getApplicant = async () => {
      try {
        const applicant = await HandleGetList('/getApplicant');
        const applicantRecord = Array.isArray(applicant) ? applicant[0] : applicant;
        setApplicantId(applicantRecord?.applicant_id ?? null);
      } catch (fetchError) {
        setMessage(fetchError.message);
        setApplicantId(null);
      }
    };
    getApplicant();
  }, []);

  //------------------Load foster homes ---------------
  useEffect(() => {
    const getHomes = async () => {
      try {
        const Homecare = await HandleGetList('/getFosterHomes');
        setHomes(Array.isArray(Homecare) ? Homecare : []);
      } catch (fetchError) {
        setMessage(fetchError.message);
        setHomes([]);
      } finally {
        setLoadingHomes(false);
      }
    };
    getHomes();
  }, []);



  async function MakeApplication(event) {
    event.preventDefault()
    setMessage('')

    if (!Application.social_worker_id || !Application.program_id || !Application.foster_home_id || !Application.application_date) {
      setMessage('Please choose a social worker, program, foster home, and application date.')
      return
    }

    if (!applicantId) {
      setMessage('Unable to find applicant details. Update your account, then try again.')
      return
    }

    try {
      const application = {
        ...Application,
        social_worker_id: Number(Application.social_worker_id),
        program_id: Number(Application.program_id),
        foster_home_id: Number(Application.foster_home_id)
      }
      await addEntryRequest(application, '/makeAplication')

      setApplication({
        social_worker_id: '',
        program_id: '',
        foster_home_id: '',
        application_date: '',
        status: '',
        notes: ''
      })
      setMessage('Your application was submitted successfully.')
    } catch (error) {
      setMessage(error.message)
    }
  }

  return (
    <>
      <NavigationBar />
      <main className="dashboard">
        <Header
          eyebrow="Our Foster Homes"
          title="Adoption Options."
          description="Our foster homes offer a secure, caring, and supportive setting for children requiring temporary protection and care."
        />

        <section>

        </section>
        <form>
          <label className={styles.DisplayLabel}>Arrange an adoption. </label>
        </form>
        <section className={styles.forms}>
          {/*-----------------------schedule appointments--------------  */}
          <form onSubmit={MakeApplication} className={styles.fosterHomesContainer}>

            <div className={styles.fosterHomeCard}>
              <h2>Social Worker</h2>
              <p>
                Choose a social worker who can support
                you throughout your adoption process and appointment.
              </p>
              <select
                required
                value={Application.social_worker_id}
                onChange={(e) => setApplication((current) => ({ ...current, social_worker_id: e.target.value }))}
                style={{ width: '200px', padding: '19px', borderRadius: '11px', border: '1px solid #ccc', cursor: 'pointer' }}
              >
                <option value="">
                  Choose a Social Worker
                </option>
                {showWorkers.map((worker) => (
                  <option key={worker.social_worker_id} value={worker.social_worker_id}>
                    {worker.worker_name || 'Social worker'}
                    {worker.s_specialisation ? ` (${worker.s_specialisation})` : ''}
                  </option>
                ))}
                {loadingWorkers && <option value="" disabled>Retrieving social workers...</option>}
                {!loadingWorkers && showWorkers.length === 0 && <option value="" disabled>There are no social workers available</option>}
              </select>
            </div>
            <div className={styles.fosterHomeCard}>
              <h2>Program</h2>
              <p>
                Our programs offer children and families the care, support,
                and guidance they need throughout the adoption and foster
                care process.
              </p>
              <select
                required
                value={Application.program_id}
                onChange={(e) => setApplication((current) => ({ ...current, program_id: e.target.value }))}
                style={{ width: '200px', padding: '19px', borderRadius: '11px', border: '1px solid #ccc', cursor: 'pointer' }}
              >
                <option value="">
                  Choose a Program.
                </option>
                {Display_allPrograms.map((worker) => (
                  <option key={worker.program_id} value={worker.program_id}>
                    {worker.ad_name}
                  </option>
                ))}
                {loadingPrograms && <option value="" disabled>Retrieving programs...</option>}
                {!loadingPrograms && Display_allPrograms.length === 0 && <option value="" disabled>No programs are available</option>}
              </select>
            </div>

            <div className={styles.fosterHomeCard}>
              <h2>Foster home</h2>
              <p>
                Select a foster home to include in your application.
              </p>
              <select
                required
                value={Application.foster_home_id}
                onChange={(e) => setApplication((current) => ({ ...current, foster_home_id: e.target.value }))}
                style={{ width: '200px', padding: '19px', borderRadius: '11px', border: '1px solid #ccc', cursor: 'pointer' }}
              >
                <option value="">
                  Choose a Foster Home.
                </option>
                {showHomes.map((home) => (
                  <option key={home.foster_home_id} value={home.foster_home_id}>
                    {home.fh_name || 'Foster home'}
                    {home.fh_available_spaces != null ? ` (${home.fh_available_spaces} spaces)` : ''}
                  </option>
                ))}
                {loadingHomes && <option value="" disabled>Loading foster homes...</option>}
                {!loadingHomes && showHomes.length === 0 && <option value="" disabled>No approved homes with available spaces</option>}
              </select>
            </div>

            {/*----------Recommend a preferred date for the appointment-------*/}
            <div className={styles.fosterHomeCard}>
              <h2>Appointment date</h2>
              <p>
                Choose a date that works for your appointment with our
                social worker.
              </p>
              <div>
                <label htmlFor="ChildDOB"></label>
                <input
                  required
                  value={Application.application_date}
                  onChange={(e) => setApplication((current) => ({ ...current, application_date: e.target.value }))}
                  type="date"
                  id="ChildDOB"
                  min={new Date().toISOString().split('T')[0]}
                  style={{ width: '200px', padding: '19px', borderRadius: '11px', border: '1px solid #ccc' }}
                />
              </div>
            </div>

            {/*-------------Include adoption notes for additional context-------*/}
            <div className={styles.fosterHomeCard}>
              <h2>Notes about adoption</h2>
              <p>
                Are there any special requests for the appointment?
              </p>

              <label htmlFor="appointment-notes">Extra notes</label>
              <textarea
                id="application-notes"
                name="notes"
                value={Application.notes}
                onChange={(e) => setApplication((current) => ({ ...current, notes: e.target.value }))}
                rows={4}
                style={{ width: '100%', maxWidth: '420px', height: '170px', padding: '12px', borderRadius: '11px', border: '1px solid #ccc', resize: 'vertical' }}
              />
            </div>
            {message && <p role="alert" style={{ width: '100%', margin: '8px 0', color: message.includes('successfully') ? '#176b3a' : '#a12622' }}>{message}</p>}
            <button type="submit" className="pressBtn">Submit</button>
          </form>
          {/*------------------appointments section ends-----------------  */}
        </section>

        <section>

          <div className={stylesBoxM.sectionHeader}>
            <h1></h1>
            <h1>Get to Know Our Social Workers</h1>
            <p >
              Our social workers are essential in helping children and prospective
              adoptive parents. They explain the adoption
              process, carry out assessments, offer guidance, and help
              families navigate important decisions.

              For adoption questions or help with your application,
              you can schedule a meeting with one of our social workers.
            </p>
          </div>

        </section>

      </main>
      <Footer />
    </>
  )
}
